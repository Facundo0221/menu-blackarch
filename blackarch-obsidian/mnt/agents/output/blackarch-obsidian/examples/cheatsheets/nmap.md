# nmap Cheatsheet

## Escaneo básico
```bash
nmap target
nmap -sV target          # Detectar versiones
nmap -O target           # Detección de OS
nmap -A target           # Todo en uno
```

## Escaneo de puertos
```bash
nmap -p- target          # Todos los puertos
nmap -p 80,443 target    # Puertos específicos
nmap --top-ports 1000    # Top 1000
nmap -F target           # Fast scan (top 100)
```

## Scripts NSE
```bash
nmap --script vuln target
nmap --script smb-enum-shares target
nmap --script http-enum target
nmap --script dns-brute target
```

## Timing y evasión
```bash
nmap -T0 target          # Paranoid (muy lento)
nmap -T4 target          # Agressivo
nmap -f target           # Fragmentar paquetes
nmap --randomize-hosts   # Randomizar orden
```

## Output
```bash
nmap -oN file.nmap       # Normal
nmap -oX file.xml        # XML
nmap -oG file.gnmap      # Greppable
nmap -oA prefix          # Todos los formatos
```

## UDP
```bash
nmap -sU target
nmap -sU --top-ports 100 target
```
