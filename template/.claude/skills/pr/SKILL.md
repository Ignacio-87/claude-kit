---
name: pr
description: Abre un pull request con descripción completa, linkeando el spec si existe.
disable-model-invocation: true
---

# Pull request

## Contexto

!`git status --short --branch`
!`git log --oneline origin/HEAD..HEAD 2>/dev/null || git log --oneline -10`

## Procedimiento

1. Verificá que la branch no sea `main`/`master` y que tenga commits propios.
2. Si la branch no está en el remoto, el push lo tiene que hacer **el usuario** — pediselo, no lo hagas vos.
3. Redactá el cuerpo del PR con la plantilla de abajo.
4. **Mostrale el título y el cuerpo al usuario y esperá su OK explícito.** Abrir un PR es una acción hacia afuera: nunca la ejecutes sin confirmación.
5. Recién ahí: `gh pr create --title "..." --body "..."`.

## Plantilla

```markdown
## Qué cambia
Dos o tres bullets en lenguaje llano.

## Por qué
El problema que resuelve. Linkeá `docs/specs/<slug>/proposal.md` si existe.

## Cómo se probó
Comandos corridos y su resultado. Si no se probó, decilo — no lo maquilles.

## Riesgo
Qué se puede romper y cómo se revierte.
Marcá acá cualquier migración de datos o cambio de schema.
```

## Reglas

- El título del PR sigue Conventional Commits, igual que los commits.
- "Cómo se probó" tiene que ser verificable. Si los tests fallaron, ponelo con el output.
- Nada de trailers generados ni firmas automáticas.
