#!/usr/bin/env bash
# ─── CORE: Paths, Colors, Database, Profiles ───

# Resolve paths
if [[ -z "${PROJECT_ROOT:-}" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
fi

# ─── DIRECTORIES ───
BAO_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/blackarch-obsidian"
CACHE_DIR="$BAO_DIR/cache"
PROFILE_FILE="$BAO_DIR/.profile"

# ─── PROFILE SYSTEM ───
# Perfil activo: lee de $BAO_DIR/.profile o usa "default"
bao_get_profile() {
  if [[ -s "$PROFILE_FILE" ]]; then
    head -n1 "$PROFILE_FILE" | tr -d '[:space:]'
  else
    echo "default"
  fi
}

BAO_PROFILE="$(bao_get_profile)"
PROFILE_DIR="$BAO_DIR/profiles/$BAO_PROFILE"
DATA_DIR="$PROFILE_DIR"
CMD_DIR="$DATA_DIR/commands"
SHEET_DIR="$DATA_DIR/cheatsheets"
NOTE_DIR="$DATA_DIR/notes"
FAVS="$DATA_DIR/favorites"

# ─── GLOBAL FILES ───
HISTORY="$CACHE_DIR/history"
DB="$CACHE_DIR/tools.db"

# ─── ENSURE STRUCTURE ───
bao_ensure_dirs() {
  mkdir -p "$CACHE_DIR"
  mkdir -p "$CMD_DIR" "$SHEET_DIR" "$NOTE_DIR"
  touch "$HISTORY" "$FAVS"
}

# ─── PROFILE SWITCH ───
bao_switch_profile() {
  local new_profile="$1"
  echo "$new_profile" > "$PROFILE_FILE"
  echo "✅ Profile switched to: $new_profile"
  echo "   Restart blackarch-obsidian to apply."
}

# ─── LIST PROFILES ───
bao_list_profiles() {
  if [[ -d "$BAO_DIR/profiles" ]]; then
    for d in "$BAO_DIR/profiles"/*/; do
      [[ -d "$d" ]] || continue
      local name="$(basename "$d")"
      if [[ "$name" == "$BAO_PROFILE" ]]; then
        echo "▸ $name (active)"
      else
        echo "  $name"
      fi
    done
  fi
}

# ─── CREATE PROFILE ───
bao_create_profile() {
  local name="$1"
  local profile_path="$BAO_DIR/profiles/$name"
  mkdir -p "$profile_path/commands" "$profile_path/cheatsheets" "$profile_path/notes"
  touch "$profile_path/favorites"
  echo "✅ Profile '$name' created."
}

# ─── ANSI COLORS ───
C_RESET='\033[0m'
C_BOLD='\033[1m'
C_DIM='\033[2m'
C_ITALIC='\033[3m'
C_RED='\033[38;5;203m'
C_GREEN='\033[38;5;120m'
C_YELLOW='\033[38;5;220m'
C_BLUE='\033[38;5;117m'
C_PURPLE='\033[38;5;183m'
C_CYAN='\033[38;5;159m'
C_ORANGE='\033[38;5;208m'
C_PINK='\033[38;5;212m'
C_GRAY='\033[38;5;245m'
C_DARK='\033[38;5;240m'
C_BG_HEADER='\033[48;5;234m'
C_BG_PANEL='\033[48;5;235m'

# ─── NOTIFY ───
bao_notify() {
  local title="$1" msg="$2"
  if command -v notify-send &>/dev/null; then
    notify-send "$title" "$msg" 2>/dev/null || true
  fi
}

# ─── DATABASE: Check if a package is a security tool ───
is_security_tool() {
  local pkg="$1" desc="$2" groups="$3"
  [[ "$groups" == *"blackarch-"* ]] && return 0
  local name_lower="${pkg,,}" desc_lower="${desc,,}"
  local kw
  for kw in "${SECURITY_KEYWORDS[@]}"; do
    [[ "$name_lower" == *"$kw"* ]] && return 0
  done
  for kw in "${DESC_KEYWORDS[@]}"; do
    [[ "$desc_lower" == *"$kw"* ]] && return 0
  done
  return 1
}

# ─── DATABASE: Build ───
db_build() {
  bao_ensure_dirs
  if [[ -s "$DB" ]]; then return 0; fi

  echo "🔧 Scanning packages..." >&2

  pacman -Qq | while read -r pkg; do
    local info groups desc ver size
    info=$(pacman -Qi "$pkg" 2>/dev/null) || continue
    groups=$(echo "$info" | awk -F': ' '/^Groups/{print $2}')
    desc=$(echo "$info" | awk -F': ' '/^Description/{print $2}')
    ver=$(echo "$info" | awk -F': ' '/^Version/{print $2}')
    size=$(echo "$info" | awk -F': ' '/^Installed Size/{print $2}')

    is_security_tool "$pkg" "$desc" "$groups" || continue

    local cat
    cat=$(cat_infer "$pkg" "$groups" "$desc")

    local bins=""
    bins=$(pacman -Ql "$pkg" 2>/dev/null | grep '/usr/bin/' | sed 's|.*/||' | tr '\n' ',' | sed 's/,$//')

    printf "%s\t%s\t%s\t%s\t%s\t%s\n" "$pkg" "$cat" "$desc" "$ver" "$size" "$bins"
  done > "$DB"

  local count
  count=$(wc -l < "$DB" | tr -d ' ')
  echo "✅ $count security tools indexed" >&2
}

# ─── DATABASE: Refresh ───
db_refresh() {
  rm -f "$DB"
  db_build
}

# ─── DATABASE: Stats ───
db_stats() {
  db_build
  local total=$(wc -l < "$DB" | tr -d ' ')
  local favs=$(wc -l < "$FAVS" | tr -d ' ')
  local history=$(wc -l < "$HISTORY" | tr -d ' ')
  local cmds=$(find "$CMD_DIR" -type f 2>/dev/null | wc -l)
  local sheets=$(find "$SHEET_DIR" -type f 2>/dev/null | wc -l)
  local notes=$(find "$NOTE_DIR" -type f 2>/dev/null | wc -l)

  echo ""
  echo "🧠 ${C_BOLD}BlackArch Obsidian Stats${C_RESET}"
  echo "${C_GRAY}═══════════════════════════════════════${C_RESET}"
  echo "  ${C_BLUE}Profile:${C_RESET}      ${C_YELLOW}$BAO_PROFILE${C_RESET}"
  echo "  ${C_GRAY}Tools indexed:${C_RESET}  $total"
  echo "  ${C_GRAY}Favorites:${C_RESET}      $favs"
  echo "  ${C_GRAY}History:${C_RESET}        $history"
  echo "  ${C_GRAY}Command files:${C_RESET}  $cmds"
  echo "  ${C_GRAY}Cheatsheets:${C_RESET}    $sheets"
  echo "  ${C_GRAY}Notes:${C_RESET}          $notes"
  echo ""
}

# ─── KEYWORDS ───
SECURITY_KEYWORDS=(
  nmap masscan zmap unicornscan amap dnmap rustscan naabu
  wireshark tshark tcpdump scapy bettercap ettercap
  burpsuite zap owasp dirb dirbuster gobuster ffuf wfuzz feroxbuster
  nikto sqlmap sqlninja nosqlmap ghauri dalfox commix xsser
  metasploit msfconsole msfvenom empire covenant cobalt strike
  john hashcat hydra medusa ncrack crowbar patator jwt
  aircrack wifite reaver pixiewps bully kismet
  nessus openvas nuclei sn1per
  bloodhound sharphound crackmapexec enum4linux ldapdomaindump
  impacket responder mitm6 evil-winrm powersploit
  volatility sleuthkit autopsy binwalk foremost testdisk photorec
  radare2 ghidra ida hopper cutter
  gdb peda pwndbg gef
  pwntools ropper ropgadget checksec one_gadget
  proxychains tor nmap-ncat ncat socat netcat
  massdns dnsrecon dnsenum fierce theharvester recon-ng maltego
  spiderfoot osint sherlock social-engineer
  steghide zsteg outguess stegsolve
  openssl gpg gnupg cryptsetup
  sshuttle chisel ligolo-ng ligolo frp ngrok
  bloodhound-python ldapsearch kerbrute
  mimikatz rubeus certify sharpup seatbelt
  exploitdb searchsploit
  arp-scan netdiscover fping hping3
  katana hakrawler gau waybackurls
  jwt-tool jwt-hack jwt-cracker
  postman insomnia
  ysoserial marshalsec
  peass linpeas winpeas
  pspy linux-exploit-suggester
  lynis chkrootkit rkhunter aide
  snort suricata zeek bro
  ossec wazuh
  clamav yara
  openvpn wireguard
  macchanger
  iptraf-ng iftop nethogs bmon
  iperf3 netperf
  whois dig host traceroute mtr
  curl wget
  net-tools iproute2
  iptables nftables ufw firewalld
  fail2ban logrotate rsyslog auditd
  aide tripwire samhain
  osquery falco sysdig
  lsof strace ltrace
  sysstat procps htop btop
  vim nano neovim
  git python python-pip ruby rubygems perl go rust nodejs npm
  docker podman kubernetes kubectl terraform ansible
  aws-cli azure-cli gcloud
)

DESC_KEYWORDS=(
  security exploit penetration pentest reconnaissance scanner
  vulnerability forensic malware reverse fuzzer sniffing
  wireless cracking hacking audit intrusion detection
  packet network protocol analysis spoofing steganography
  cryptography password hash bruteforce osint intelligence
  "penetration testing" "vulnerability scanner" "network scanner"
  "password cracker" "wireless audit" "forensic tool"
  "malware analysis" "reverse engineering" "fuzz testing"
  "intrusion detection" "packet sniffer" "port scanner"
  "web scanner" "sql injection" "xss" "csrf"
  "buffer overflow" "heap overflow" "rop" "shellcode"
)
