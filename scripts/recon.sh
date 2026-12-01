#!/bin/bash
# Script de reconhecimento inicial no laboratório (Kali -> Metasploitable 2)
# Uso: ./recon.sh <IP_ALVO>

TARGET=${1:-192.168.56.101}

echo "[*] Iniciando varredura Nmap em $TARGET..."
nmap -sV -sC -p 21,80,139,445 "$TARGET"

echo ""
echo "[*] Enumerando usuários SMB com enum4linux..."
enum4linux -U "$TARGET" | grep -E "user:\[|Account:"
