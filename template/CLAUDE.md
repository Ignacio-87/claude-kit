# <NOMBRE DEL PROYECTO> — Instrucciones para Claude

> Este archivo se carga en **cada** prompt. Es costo fijo de contexto.
> Poné acá solo **hechos** que no cambian. Los procedimientos van en `.claude/skills/`,
> las reglas innegociables en `.claude/hooks/`.
> Objetivo: menos de 80 líneas.

## Qué es esto

<Una o dos frases: qué hace la app y para quién.>

## Stack

- <lenguaje / runtime / framework>
- <base de datos>
- <deploy>

## Comandos

```bash
<comando>   # instalar
<comando>   # dev
<comando>   # build
<comando>   # tests
<comando>   # lint
<comando>   # typecheck
```

## Estructura

```
src/
  <dir>/    <qué vive acá>
  <dir>/    <qué vive acá>
```

## Invariantes

<Lo que se rompe si se ignora. Sé concreto — "andá con cuidado" no sirve.>

- <ej: corre en producción con usuarios reales; cualquier cambio de schema requiere confirmación humana>
- <ej: el campo X es la fuente autoritativa de Y; nunca derivarlo por otro camino>

## Cómo se trabaja acá

Flujo: **GitHub Flow**. `main` siempre desplegable, ramas de trabajo con prefijo, merge por PR.

| Situación | Comando |
|---|---|
| Cambio no trivial | `/spec` primero, después implementar |
| Arrancar a trabajar | `/feature-start <slug>` |
| Implementar con tests | `/tdd <qué>` |
| Limpiar sin cambiar comportamiento | `/refactor <qué>` |
| Commitear | `/commit` |
| Abrir PR | `/pr` |
| Revisar arquitectura | `/review-design` |

Reglas aplicadas por hooks (no son sugerencias — están bloqueadas):

- No se pushea. El push lo hace el humano.
- No se commitea directo sobre `main`.
- No se escriben archivos con secretos (`.env`, `*.pem`, claves).

Convenciones:

- Commits en Conventional Commits. Sin trailer `Co-Authored-By`.
- Solo se commitea lo que está staged. Nunca `git add -A`.
- TypeScript strict, sin `any`.

## Notas

<Rarezas del proyecto que cuestan una hora de descubrir: workarounds, gotchas de integraciones,
por qué algo está hecho de una forma que parece incorrecta.>
