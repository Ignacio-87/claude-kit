# Decisiones de diseño

## 1. Template repo, no plugin

Claude Code soporta dos formas de distribuir configuración:

| | Template (`.claude/` copiado) | Plugin (marketplace) |
|---|---|---|
| Nombres | `/commit` | `/kit:commit` |
| Actualizar | re-correr `install.sh --force` | `/plugin update` |
| Divergencia por proyecto | fácil (editás la copia) | no |
| Setup | ninguno | agregar marketplace + instalar |

**Elegido: template.** Los skills quedan con nombre corto, cada proyecto puede divergir donde tenga sentido, y no hay que instalar nada. El costo es que las actualizaciones son un `--force` manual en vez de automáticas.

Si algún día esto lo usa un equipo, migrar a plugin es directo: `plugin.json` + mover `template/.claude/{skills,agents}` a la raíz del plugin. Ver la [doc de conversión](https://code.claude.com/docs/en/plugins#convert-existing-configurations-to-plugins).

**Nota:** un plugin **no puede** shipear `CLAUDE.md` — ese archivo es siempre por proyecto. Así que incluso con plugin haría falta la parte de template.

## 2. Skill propio `/spec`, no OpenSpec (por ahora)

[OpenSpec](https://github.com/Fission-AI/openspec) es un framework de spec-driven development: `openspec init` crea `openspec/{specs,changes,archive}` y trabajás con `/opsx:propose`, `/opsx:apply`, `/opsx:archive`.

**Por qué no lo adoptamos:**

Claude Code ya tiene **plan mode** nativo, que cubre la mayor parte del valor de "alinear antes de codear". Lo único que le falta es **persistencia**: el plan es efímero, no queda en el repo, no se revisa en el PR.

Eso lo resuelve un skill de ~60 líneas que escribe tres markdowns. Sin dependencia npm global, sin un directorio `openspec/` en cada repo, sin quedar atado a la evolución de un proyecto de terceros.

**Qué sí tomamos de OpenSpec:** la forma de los artefactos (`proposal` / `design` / `tasks`) y los escenarios `WHEN/THEN`. Si más adelante querés migrar, el contenido ya está en el formato correcto.

**Cuándo reconsiderarlo** — adoptalo si aparece alguna de estas:

- Trabaja más de una persona (o más de un agente en paralelo) sobre el mismo repo
- Los cambios cruzan varios repositorios de forma rutinaria
- Querés validación y archivado automático de specs, no solo los archivos
- El volumen de specs hace que buscar a mano moleste

Con un solo dev en un solo repo, el overhead no se paga.

## 3. GitHub Flow, no Gitflow

`main` siempre desplegable, ramas de trabajo con prefijo, merge por PR, tags para releases.

Gitflow (`develop` + `release/*` + `hotfix/*`) resuelve un problema concreto: mantener varias versiones con soporte simultáneo. Si no tenés ese problema, son dos branches de larga vida y un montón de ceremonia sin contraparte.

Los prefijos (`feat/`, `fix/`, `chore/`, `refactor/`, `docs/`) son los mismos que los `type` de Conventional Commits, así que branch y commit hablan el mismo idioma.

## 4. Por qué los hooks y no solo CLAUDE.md

`CLAUDE.md` es contexto: el modelo lo lee y **generalmente** lo respeta. Un hook es código: corre siempre, sin importar el contexto, el modelo o lo largo que sea el turno.

Las tres reglas que valen la pena hacer determinísticas son las que tienen costo asimétrico — un push indebido, un commit en `main`, un `.env` sobreescrito. El resto queda como contexto, que es más barato y más flexible.

Un `CLAUDE.md` que dice "NEVER push" es una sugerencia. `guard-git.sh` es una garantía.

## 5. Por qué `paths:` en los skills de arquitectura

El campo `paths` del frontmatter hace que un skill se cargue automáticamente **solo** cuando se trabaja con archivos que matchean los globs.

Sin esto, las convenciones de React ocuparían contexto mientras editás el backend. Con esto, cada skill de arquitectura solo aparece cuando es relevante, y podés tener varios stacks en el mismo repo sin que se pisen.

Van con `user-invocable: false` porque son conocimiento de fondo, no comandos — no tiene sentido que aparezcan en el menú de `/`.
