#!/usr/bin/env bash
# Instala claude-kit en un proyecto, clonando el repo a un temporal.
#
#   # en el directorio del proyecto:
#   curl -fsSL https://raw.githubusercontent.com/Ignacio-87/claude-kit/master/bootstrap.sh | bash -s -- --stack react
#
#   # o con ruta y varios stacks:
#   ./bootstrap.sh ~/repositories/mi-proyecto --stack nestjs --stack react
#
# Opciones: --stack <nombre>  --force  --ref <branch|tag>  [ruta]
# Sin ruta, instala en el directorio actual.
set -euo pipefail

REPO="${CLAUDE_KIT_REPO:-https://github.com/Ignacio-87/claude-kit.git}"
REF="master"
ARGS=()
TARGET=""

while [ $# -gt 0 ]; do
  case "$1" in
    --ref)   REF="$2"; shift 2 ;;
    --stack) ARGS+=(--stack "$2"); shift 2 ;;
    --force) ARGS+=(--force); shift ;;
    -h|--help) sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    -*) echo "Opción desconocida: $1" >&2; exit 1 ;;
    *)  TARGET="$1"; shift ;;
  esac
done

TARGET="${TARGET:-$PWD}"
[ -d "$TARGET" ] || { echo "No existe el directorio: $TARGET" >&2; exit 1; }
TARGET="$(cd "$TARGET" && pwd)"

command -v git >/dev/null || { echo "Hace falta git." >&2; exit 1; }

TMP="$(mktemp -d)"
cleanup() { rm -rf "$TMP"; }
trap cleanup EXIT

echo "Clonando claude-kit ($REF)..."
git clone --quiet --depth 1 --branch "$REF" "$REPO" "$TMP/kit" || {
  echo "No se pudo clonar $REPO (ref: $REF)." >&2
  exit 1
}

echo "Versión: $(cd "$TMP/kit" && git rev-parse --short HEAD)"
echo

bash "$TMP/kit/install.sh" "$TARGET" ${ARGS+"${ARGS[@]}"}
