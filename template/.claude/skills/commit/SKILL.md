---
name: commit
description: Commitea lo que está staged con un mensaje en formato Conventional Commits.
disable-model-invocation: true
allowed-tools: Bash(git status:*) Bash(git diff:*) Bash(git log:*) Bash(git commit:*)
---

# Commit

## Qué está staged

!`git diff --cached --stat`

## Diff completo

!`git diff --cached`

## Procedimiento

1. Si **no hay nada staged**, pará. Mostrá qué hay sin stagear y preguntá qué incluir. **Nunca corras `git add -A` ni `git add .`** — vos no decidís qué entra al commit.
2. Escribí el mensaje a partir del diff de arriba:
   ```
   <type>(<scope>): <subject>

   <body opcional: por qué, no qué>
   ```
3. Commiteá. **No pushees** — el push lo hace el humano.

## Formato

`type` es uno de: `feat`, `fix`, `refactor`, `perf`, `test`, `docs`, `build`, `ci`, `chore`.

- `subject` en imperativo, minúscula, sin punto final, ≤ 72 caracteres.
- `scope` es el módulo tocado (`auth`, `api`, `ui`). Omitilo si el cambio es transversal.
- El body explica **por qué**, no qué — el qué ya está en el diff.
- Breaking change: `feat(api)!: ...` + footer `BREAKING CHANGE: <qué se rompe>`.

## Reglas

- **Nunca** agregues el trailer `Co-Authored-By`.
- Si el diff staged mezcla dos cambios sin relación, decilo y proponé partirlo en dos commits.
- Si ves credenciales, tokens o claves en el diff: pará y avisá. No commitees.
