# Bug Bounty Cheatsheet

## Recon pasivo (stealth)
```bash
subfinder -d target.com -all -o subs.txt
amass enum -passive -d target.com -o amass.txt
assetfinder --subs-only target.com
```

## Recon activo (cuidado con scope)
```bash
nmap -sV --top-ports 1000 -T2 target.com
httpx -l subs.txt -title -tech-detect -status-code -o alive.txt
```

## Vulnerability scanning
```bash
nuclei -l alive.txt -t ~/nuclei-templates/
nuclei -u https://target.com -t cves/
```

## XSS
```bash
gau --subs target.com | gf xss | dalfox pipe
cat urls.txt | gf redirect | qsreplace '//evil.com'
```

## IDOR / BOLA
```bash
# Test with different session cookies
# Always document scope boundaries
```

## Reporting
```bash
# Screenshot: gowitness
# Notes: keep detailed reproduction steps
```
