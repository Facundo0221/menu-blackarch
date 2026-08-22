# Notas de nmap

## Contexto
Herramienta principal de reconocimiento. La uso en casi todos los CTFs y pentests.

## Targets frecuentes
- 192.168.1.1 — Router
- 10.10.10.10 — HTB box
- 172.16.0.0/16 — Lab interno

## Flags que siempre uso
-sV -sC -O -A --reason

## Tips
- Usar `-Pn` si el host no responde a ping
- `--min-rate 10000` para escaneos rápidos en CTFs
- `-oN` siempre para tener evidencia

## Referencias
- https://nmap.org/book/
