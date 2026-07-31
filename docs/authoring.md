# Cómo escribir skills

## Dónde va cada cosa

Antes de escribir un skill, chequeá que sea lo que necesitás:

- ¿Tiene que cumplirse **siempre**, sin depender del criterio del modelo? → **hook**
- ¿Es un dato del proyecto que no cambia? → **`CLAUDE.md`**
- ¿Es un procedimiento de varios pasos que repetís? → **skill**
- ¿Es conocimiento que aplica al escribir cierto tipo de archivo? → **skill con `paths:`**
- ¿Es un análisis largo cuyo detalle no querés en tu contexto? → **agent** o skill con `context: fork`

## Anatomía

```markdown
---
name: mi-skill
description: Qué hace y cuándo usarlo. Claude decide con esto si cargarlo.
disable-model-invocation: true      # solo lo disparás vos con /mi-skill
paths: "**/*.ts"                    # carga solo al tocar estos archivos
user-invocable: false               # no aparece en el menú /
allowed-tools: Bash(npm test:*)     # pre-aprueba herramientas para este turno
context: fork                       # corre en subagente
agent: design-reviewer              # qué agente usar con context: fork
argument-hint: [slug]               # ayuda en el autocomplete
---

Instrucciones.
```

Todos los campos son opcionales. `description` es el único que conviene siempre poner.

### Contexto dinámico

Una línea `` !`comando` `` se ejecuta **antes** de que Claude vea el skill, y se reemplaza por su output. Sirve para que las instrucciones lleguen con el estado ya adentro:

```markdown
## Qué está staged
!`git diff --cached`
```

Es mejor que decirle "corré `git diff --cached`": ahorra un turno y garantiza que el dato esté.

## Reglas de escritura

**Sé breve.** Una vez que un skill carga, se queda en contexto todo el resto de la conversación. Cada línea es costo recurrente.

**Decí qué hacer, no expliques por qué.** El modelo no necesita que lo convenzas. `"Nunca corras git add -A"` > `"Es importante ser cuidadoso con el staging porque..."`.

**Poné el caso principal primero.** La `description` se trunca a 1536 caracteres en el listado.

**Sé concreto sobre los fallos.** "Manejá los errores" no significa nada. "Si no hay nada staged, pará y preguntá qué incluir" sí.

**Prohibí explícitamente lo que no querés.** Los modelos son útiles por defecto: si no decís "no pushees", puede pushear pensando que ayuda.

**Tablas de olor → arreglo** funcionan mejor que definiciones, para skills de conocimiento.

## Testear un skill

1. `/mi-skill` — ¿hace lo que esperabas?
2. Sin invocarlo, escribí algo que debería dispararlo. ¿Cargó? Si no, la `description` es débil.
3. `/context` — ¿qué skills están cargados? Confirmá que los que tienen `paths` **no** cargan cuando no corresponde.
4. Editá el `SKILL.md` — los cambios se toman en la sesión, sin reiniciar.

## Testear un hook

Los hooks se testean en aislamiento, sin Claude: reciben el payload por stdin y comunican el resultado por el exit code (`2` = deny, motivo por stderr).

```bash
printf '%s' '{"tool_input":{"command":"git push"}}' | .claude/hooks/guard-git.sh; echo "exit=$?"
```

Escribí un caso positivo, un caso negativo y **un falso positivo** por cada hook. El falso positivo es el que importa: un hook que bloquea de más es peor que no tenerlo, porque lo vas a terminar desactivando.

## Mantenimiento

Auditá una vez por mes. Si no disparaste un skill en 30 días, borralo — el que no usás igual ocupa lugar en el listado y compite por la atención del modelo al elegir cuál cargar.

Apuntá a 8–12 skills. Si tenés 25, casi seguro varios se solapan.
