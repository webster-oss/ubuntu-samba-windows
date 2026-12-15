#!/usr/bin/env bash
# Verificação rápida e somente leitura do Samba no Ubuntu.
# Uso: bash verificar-samba.sh

set -u

echo "=== Serviço smbd ==="
systemctl is-active smbd || echo "smbd não está ativo"

echo
echo "=== Porta 445 em escuta ==="
ss -tlnp 2>/dev/null | grep ':445' || echo "Nada escutando na porta 445"

echo
echo "=== Compartilhamentos configurados ==="
if command -v testparm >/dev/null 2>&1; then
    testparm -s 2>/dev/null | grep -E '^\[' || true
else
    echo "testparm não encontrado (Samba instalado?)"
fi

echo
echo "=== Endereços IP desta máquina ==="
hostname -I

echo
echo "No Windows, teste com: \\\\IP-desta-maquina\\compartilhado"
