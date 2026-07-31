#!/usr/bin/env bash
# Instala claude-kit en un proyecto.
#
#   ./install.sh <ruta-al-proyecto> [--stack nestjs] [--stack react] [--force]
#
# Idempotente: no pisa nada que ya exista salvo que pases --force.
set -euo pipefail

KIT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET=""
STACKS=()
FORCE=0

while [ $# -gt 0 ]; do
  case "$1" in
    --stack) STACKS+=("$2"); shift 2 ;;
    --force) FORCE=1; shift ;;
    -h|--help) sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    -*) echo "Opción desconocida: $1" >&2; exit 1 ;;
    *)  TARGET="$1"; shift ;;
  esac
done

[ -n "$TARGET" ] || { echo "Falta la ruta al proyecto. Usá --help." >&2; exit 1; }
[ -d "$TARGET" ] || { echo "No existe el directorio: $TARGET" >&2; exit 1; }
TARGET="$(cd "$TARGET" && pwd)"

for s in ${STACKS+"${STACKS[@]}"}; do
  [ -d "$KIT/stacks/$s" ] || { echo "Stack desconocido: $s (disponibles: $(ls "$KIT/stacks" | tr '\n' ' '))" >&2; exit 1; }
done

copied=0; skipped=0

# copy <origen> <destino-relativo>
copy() {
  local src="$1" rel="$2" dst="$TARGET/$2"
  if [ -e "$dst" ] && [ "$FORCE" -eq 0 ]; then
    echo "  = $rel (ya existe, se deja como está)"
    skipped=$((skipped + 1))
    return
  fi
  mkdir -p "$(dirname "$dst")"
  cp "$src" "$dst"
  [ -x "$src" ] && chmod +x "$dst"
  echo "  + $rel"
  copied=$((copied + 1))
}

echo "claude-kit -> $TARGET"
echo

echo "Base:"
while IFS= read -r src; do
  copy "$src" "${src#"$KIT/template/"}"
done < <(find "$KIT/template/.claude" -type f | sort)
copy "$KIT/template/CLAUDE.md" "CLAUDE.md"

for s in ${STACKS+"${STACKS[@]}"}; do
  echo
  echo "Stack $s:"
  while IFS= read -r src; do
    copy "$src" "${src#"$KIT/stacks/$s/"}"
  done < <(find "$KIT/stacks/$s/.claude" -type f | sort)
done

# --- .gitignore ---
echo
GI="$TARGET/.gitignore"
if [ -f "$GI" ] && grep -q '^\.claude/settings\.local\.json' "$GI"; then
  echo ".gitignore: ya configurado"
elif [ -f "$GI" ] && grep -qE '^\.claude/?$' "$GI"; then
  echo ".gitignore: ⚠  contiene '.claude' a secas — eso ignora skills, agents y hooks."
  echo "             Reemplazalo por el contenido de template/gitignore.snippet:"
  echo
  sed 's/^/               /' "$KIT/template/gitignore.snippet"
else
  cat "$KIT/template/gitignore.snippet" >> "$GI"
  echo ".gitignore: reglas de Claude agregadas"
fi

# --- secciones de CLAUDE.md por stack ---
# Idempotente vía los marcadores <!-- claude-kit:<stack> -->.
for s in ${STACKS+"${STACKS[@]}"}; do
  section="$KIT/stacks/$s/CLAUDE.section.md"
  [ -f "$section" ] || continue
  if grep -q "claude-kit:$s" "$TARGET/CLAUDE.md" 2>/dev/null; then
    echo "CLAUDE.md: sección '$s' ya presente"
  else
    printf '\n' >> "$TARGET/CLAUDE.md"
    cat "$section" >> "$TARGET/CLAUDE.md"
    echo "CLAUDE.md: sección '$s' agregada"
  fi
done

echo
echo "Listo: $copied archivos copiados, $skipped ya existían."
echo
echo "Siguientes pasos:"
echo "  1. Completá los <placeholders> y TODO de $TARGET/CLAUDE.md"
echo "     (las secciones de stack ya están agregadas al final)"
echo "  2. Ajustá los comandos permitidos en $TARGET/.claude/settings.json"
echo "  3. Abrí Claude Code ahí y corré /help para ver los skills"
