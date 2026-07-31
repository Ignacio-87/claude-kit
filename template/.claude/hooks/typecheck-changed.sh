#!/usr/bin/env bash
# PostToolUse/Write|Edit — typecheck del paquete que contiene el archivo editado.
# Exit 2 devuelve los errores a Claude para que los arregle. Exit 0 = todo bien o no aplica.
set -uo pipefail

path=$(jq -r '.tool_input.file_path // ""')
case "$path" in
  *.ts|*.tsx) ;;
  *) exit 0 ;;
esac

[ -f "$path" ] || exit 0

# Subir desde el archivo hasta encontrar el tsconfig.json más cercano.
dir=$(dirname "$path")
root="${CLAUDE_PROJECT_DIR:-$PWD}"
pkg=""
while [ "$dir" != "/" ] && [ "$dir" != "." ]; do
  if [ -f "$dir/tsconfig.json" ]; then
    pkg="$dir"
    break
  fi
  case "$dir" in "$root") break ;; esac
  dir=$(dirname "$dir")
done

[ -z "$pkg" ] && exit 0

out=$(cd "$pkg" && npx --no-install tsc --noEmit 2>&1)
status=$?

# npx sin tsc instalado: no es un error del código, salir en silencio.
if [ $status -ne 0 ] && printf '%s' "$out" | grep -q 'could not determine executable\|not found'; then
  exit 0
fi

if [ $status -ne 0 ]; then
  echo "Errores de TypeScript en $pkg (arreglalos antes de seguir):" >&2
  printf '%s\n' "$out" | head -40 >&2
  exit 2
fi

exit 0
