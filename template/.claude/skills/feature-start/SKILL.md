---
name: feature-start
description: Crea una branch de trabajo siguiendo GitHub Flow, partiendo de un main actualizado.
argument-hint: [slug-del-cambio]
disable-model-invocation: true
allowed-tools: Bash(git status:*) Bash(git branch:*) Bash(git fetch:*) Bash(git switch:*) Bash(git pull:*)
---

# Empezar una feature

## Estado actual

!`git status --short --branch`

## Procedimiento

1. **Working tree limpio.** Si el output de arriba muestra cambios sin commitear, pará y preguntale al usuario qué hacer con ellos. No stashees por tu cuenta.
2. `git fetch origin` y actualizá la branch base (`main`, o `master` si el repo usa ese nombre).
3. Elegí el prefijo según el tipo de cambio:
   - `feat/` — funcionalidad nueva
   - `fix/` — corrección de bug
   - `chore/` — build, deps, tooling
   - `refactor/` — cambio interno sin cambio de comportamiento
   - `docs/` — solo documentación
4. Creá la branch: `git switch -c <prefijo>/<slug>` usando "$ARGUMENTS" en kebab-case.
5. Si existe `docs/specs/<slug>/`, mencionalo — es el spec que guía este trabajo.

## Reglas

- Una branch = un cambio coherente. Si el slug describe dos cosas, son dos branches.
- El slug va en kebab-case, sin el número de ticket adelante (va en el título del PR).
- Nunca partas de otra branch de feature salvo que el usuario lo pida explícitamente.
