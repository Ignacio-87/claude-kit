#!/usr/bin/env bash
# PreToolUse/Write|Edit — impide escribir sobre archivos que contienen secretos.
# Exit 2 = deny.
set -uo pipefail

path=$(jq -r '.tool_input.file_path // ""')
[ -z "$path" ] && exit 0

base=$(basename "$path")

# Plantillas sin valores reales: siempre permitidas. Va primero para ganarle a `.env.*`.
case "$base" in
  *.example|*.template|*.sample|*.dist) exit 0 ;;
esac

case "$base" in
  .env|.env.*|*.pem|*.key|*.p12|*.pfx|id_rsa|id_ed25519|credentials|credentials.*|*.keystore)
    echo "Bloqueado: '$base' puede contener secretos. Editalo vos a mano — Claude no debe escribir credenciales." >&2
    exit 2
    ;;
esac

# .env.example y .env.template sí se pueden tocar: son plantillas sin valores reales.
exit 0
