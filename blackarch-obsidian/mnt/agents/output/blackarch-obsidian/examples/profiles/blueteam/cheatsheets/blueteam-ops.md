# Blue Team Cheatsheet

## Network analysis
```bash
zeek -C -r capture.pcap
suricata -c /etc/suricata/suricata.yaml -r capture.pcap
tshark -r capture.pcap -Y "http.request"
```

## Log analysis
```bash
cat /var/log/auth.log | grep "Failed password"
journalctl -u sshd --since "1 hour ago"
```

## File analysis
```bash
yara -r rules/ suspicious/
clamscan -r suspicious/
```

## System hardening
```bash
auditctl -w /etc/passwd -p wa -k identity_changes
auditctl -w /etc/shadow -p wa -k shadow_changes
```

## Memory forensics
```bash
volatility -f memory.dmp imageinfo
volatility -f memory.dmp pslist
volatility -f memory.dmp netscan
```

## IOC hunting
```bash
# Look for:
# - Unusual outbound connections
# - Base64 encoded commands
# - Scheduled tasks / cron jobs
# - New services
# - Modified binaries
```
