---
name: review-design
description: Audita el diff actual contra principios de diseño, en un subagente aparte.
disable-model-invocation: true
context: fork
agent: design-reviewer
background: false
---

Revisá el diseño de los cambios de esta branch.

Diff contra la branch base:

!`git diff main...HEAD --stat 2>/dev/null || git diff HEAD --stat`

Seguí tu procedimiento de revisión de diseño sobre esos archivos. Reportá los hallazgos ordenados por impacto, cada uno con su costo concreto. Si el diseño está bien, decilo en una línea.

Complementa —no reemplaza— a `/code-review` (bugs) y `/security-review` (seguridad).
