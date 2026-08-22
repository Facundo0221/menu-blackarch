#!/usr/bin/env bash
# ─── CATEGORIES: Emojis and inference ───

declare -A CAT_EMOJI=(
  [recon]="🕵️" [scanner]="🔎" [exploitation]="💣" [forensic]="🔍"
  [wireless]="📶" [webapp]="🌐" [sniffer]="👃" [cracker]="🔑"
  [crypto]="🔐" [malware]="☠️" [social]="👥" [dos]="💥"
  [stego]="🖼️" [tunnel]="🚇" [proxy]="🔄" [misc]="📦"
  [backdoor]="🚪" [binary]="🧩" [debugger]="🐛" [fuzzer]="🎲"
  [hardware]="💻" [mobile]="📱" [networking]="🌐" [windows]="🪟"
  [defensive]="🛡️" [anti-forensic]="🧹" [code-audit]="📋" [database]="🗄️"
  [decompiler]="📜" [disassembler]="⚙️" [drone]="🛸" [fingerprint]="👁️"
  [firmware]="🔧" [honeypot]="🍯" [ids]="🚨" [keylogger]="⌨️"
  [nfc]="📡" [packer]="📦" [radio]="📻" [reversing]="🔄"
  [spoof]="🎭" [voip]="📞" [bluetooth]="🔵" [automobile]="🚗"
  [automation]="🤖" [osint]="🌍"
)

# Infer category from package name, groups, and description
cat_infer() {
  local pkg="$1" groups="$2" desc="$3"
  local name_lower="${pkg,,}" desc_lower="${desc,,}"

  # 1. BlackArch group takes precedence
  local ba_cat=""
  ba_cat=$(echo "$groups" | tr ' ' '\n' | grep '^blackarch-' | head -1 | sed 's/blackarch-//')
  [[ -n "$ba_cat" ]] && { echo "$ba_cat"; return; }

  # 2. Name-based inference
  case "$name_lower" in
    *nmap*|*masscan*|*zmap*|*unicornscan*|*amap*|*dnsrecon*|*dnsenum*|*fierce*|*theharvester*|*recon-ng*|*maltego*|*spiderfoot*|*sherlock*|*osint*|*recon*)
      echo "recon"; return ;;
    *nikto*|*dirb*|*dirbuster*|*gobuster*|*ffuf*|*wfuzz*|*feroxbuster*|*nuclei*|*katana*|*hakrawler*|*gau*|*waybackurls*|*scanner*)
      echo "scanner"; return ;;
    *sqlmap*|*sqlninja*|*nosqlmap*|*ghauri*|*dalfox*|*commix*|*xsser*|*burpsuite*|*zap*|*owasp*|*webapp*|*webscan*)
      echo "webapp"; return ;;
    *metasploit*|*msfconsole*|*msfvenom*|*empire*|*covenant*|*cobalt*|*strike*|*pwntools*|*exploit*)
      echo "exploitation"; return ;;
    *john*|*hashcat*|*hydra*|*medusa*|*ncrack*|*crowbar*|*patator*|*jwt*|*cracker*|*brute*)
      echo "cracker"; return ;;
    *aircrack*|*wifite*|*reaver*|*pixiewps*|*bully*|*kismet*|*wifi*|*wireless*)
      echo "wireless"; return ;;
    *wireshark*|*tshark*|*tcpdump*|*scapy*|*bettercap*|*ettercap*|*iptraf*|*iftop*|*nethogs*|*sniff*)
      echo "sniffer"; return ;;
    *volatility*|*sleuthkit*|*autopsy*|*binwalk*|*foremost*|*testdisk*|*photorec*|*bulk_extractor*|*forensic*)
      echo "forensic"; return ;;
    *radare2*|*ghidra*|*ida*|*hopper*|*cutter*|*decompiler*|*disassembler*|*revers*)
      echo "reversing"; return ;;
    *gdb*|*peda*|*pwndbg*|*gef*|*lldb*|*debug*)
      echo "debugger"; return ;;
    *bloodhound*|*sharphound*|*crackmapexec*|*enum4linux*|*ldapdomaindump*|*impacket*|*responder*|*mitm6*|*evil-winrm*|*powersploit*|*rubeus*|*certify*|*mimikatz*|*windows*)
      echo "windows"; return ;;
    *steghide*|*zsteg*|*outguess*|*stegsolve*|*steg*)
      echo "stego"; return ;;
    *proxychains*|*chisel*|*ligolo*|*sshuttle*|*frp*|*ngrok*|*tunnel*)
      echo "tunnel"; return ;;
    *tor*|*torsocks*|*i2p*|*proxy*)
      echo "proxy"; return ;;
    *lynis*|*chkrootkit*|*rkhunter*|*aide*|*tripwire*|*samhain*|*osquery*|*falco*|*sysdig*|*auditd*|*defens*)
      echo "defensive"; return ;;
    *snort*|*suricata*|*zeek*|*bro*|*ossec*|*wazuh*|*ids*|*ips*)
      echo "ids"; return ;;
    *clamav*|*yara*|*malware*|*virus*)
      echo "malware"; return ;;
    *ropper*|*ropgadget*|*checksec*|*pwntools*|*one_gadget*|*binary*)
      echo "binary"; return ;;
    *searchsploit*|*exploitdb*)
      echo "exploitation"; return ;;
    *arp-scan*|*netdiscover*|*fping*|*hping3*|*massdns*|*network*)
      echo "networking"; return ;;
    *ysoserial*|*marshalsec*)
      echo "exploitation"; return ;;
    *peass*|*linpeas*|*winpeas*|*pspy*|*linux-exploit-suggester*)
      echo "misc"; return ;;
    *nessus*|*openvas*)
      echo "scanner"; return ;;
    *set*|*social*|*phishing*|*spear*|*social-engineer*)
      echo "social"; return ;;
  esac

  # 3. Description-based fallback
  if [[ "$desc_lower" == *"penetration"* || "$desc_lower" == *"pentest"* || "$desc_lower" == *"security"* || "$desc_lower" == *"exploit"* || "$desc_lower" == *"hack"* ]]; then
    echo "misc"
  else
    echo "misc"
  fi
}
