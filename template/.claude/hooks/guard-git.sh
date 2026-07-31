#!/usr/bin/env bash
# PreToolUse/Bash — bloquea pushes y commits directos sobre la branch principal.
# Recibe el payload del hook por stdin. Exit 2 = deny (el motivo va a stderr).
set -uo pipefail

cmd=$(jq -r '.tool_input.command // ""')
[ -z "$cmd" ] && exit 0

# --- git push ---
if printf '%s' "$cmd" | grep -Eq '(^|[;&|]|\s)git\s+(-[^ ]+\s+)*push(\s|$)'; then
  if [ "${CLAUDE_ALLOW_PUSH:-0}" = "1" ]; then
    exit 0
  fi
  echo "Bloqueado: pushear es responsabilidad del humano. Pedile al usuario que corra el push, o relanzá con CLAUDE_ALLOW_PUSH=1 si él lo autorizó explícitamente." >&2
  exit 2
fi

# --- git commit sobre la branch principal ---
if printf '%s' "$cmd" | grep -Eq '(^|[;&|]|\s)git\s+(-[^ ]+\s+)*commit(\s|$)'; then
  # Repo recién inicializado: el primer commit va a la branch principal por definición,
  # no hay nada que proteger todavía.
  if ! git rev-parse --verify HEAD >/dev/null 2>&1; then
    exit 0
  fi

  branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "")
  case "$branch" in
    main|master)
      echo "Bloqueado: commit directo sobre '$branch'. Este proyecto usa GitHub Flow — creá una branch con /feature-start antes de commitear." >&2
      exit 2
      ;;
  esac
fi

exit 0
