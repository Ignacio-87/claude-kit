---
name: spec
description: Escribe un spec persistente (proposal + design + tasks) antes de codear un cambio no trivial.
argument-hint: [descripción del cambio]
disable-model-invocation: true
---

# Spec de un cambio

Objetivo: dejar en el repo la decisión de **qué** se va a construir y **por qué**, antes de escribir código. El spec se commitea y se revisa en el PR.

## Procedimiento

1. **Entender antes de escribir.** Leé el código relevante. Si el pedido es ambiguo en algo que cambia el diseño, preguntá con `AskUserQuestion` — no adivines.
2. Elegí un `<slug>` corto en kebab-case a partir de "$ARGUMENTS".
3. Creá `docs/specs/<slug>/` con los tres archivos de abajo.
4. Mostrale al usuario un resumen de 5 líneas y **pará**. No implementes nada en este turno.

## `proposal.md`

```markdown
# <Título>

## Problema
Qué duele hoy, con evidencia concreta (archivo, comportamiento, ticket).

## Por qué ahora
Qué lo desbloquea o qué se rompe si no se hace.

## Alcance
- Incluye: ...
- **No** incluye: ...   <- explícito, es lo que evita el scope creep

## Criterios de aceptación
- WHEN <situación> THEN <resultado observable>
- WHEN <caso borde> THEN <resultado observable>
```

## `design.md`

```markdown
# Diseño

## Enfoque
Cómo se resuelve, en prosa. Máximo 2 párrafos.

## Archivos afectados
| Archivo | Cambio |
|---|---|
| `ruta/al/archivo.ts` | qué se toca |

## Alternativas descartadas
- **<opción>** — por qué no.

## Riesgos
Migraciones de datos, cambios de contrato de API, breaking changes.
Si toca un schema de base de datos: decilo acá y marcá que requiere confirmación humana.
```

## `tasks.md`

```markdown
# Tareas

- [ ] 1. <tarea verificable>
- [ ] 2. <tarea verificable>
- [ ] N. Actualizar tests
- [ ] N+1. Actualizar docs si cambió el contrato público
```

## Reglas

- Los criterios de aceptación van en `WHEN/THEN` con resultados **observables** — nada de "funciona bien".
- Cada tarea tiene que ser verificable sola. Si no sabés cómo verificarla, está mal escrita.
- Un spec que no cabe en una pantalla por archivo es un cambio que hay que partir en dos.
- Si el cambio es trivial (un fix de una línea, un typo), decilo y no generes el spec.
