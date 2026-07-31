# claude-kit

Scaffolding de configuración de Claude Code: skills, agents, hooks y un `CLAUDE.md` base, listos para copiar a cualquier proyecto.

## Instalar

**Sin clonar** — parado en el directorio del proyecto:

```bash
curl -fsSL https://raw.githubusercontent.com/Ignacio-87/claude-kit/master/bootstrap.sh | bash -s -- --stack nestjs --stack react
```

Clona el kit a un temporal, instala y limpia. Si preferís leer el script antes de correrlo (razonable para cualquier `curl | bash`):

```bash
curl -fsSL https://raw.githubusercontent.com/Ignacio-87/claude-kit/master/bootstrap.sh -o /tmp/bootstrap.sh
less /tmp/bootstrap.sh && bash /tmp/bootstrap.sh --stack react
```

**Con el repo clonado:**

```bash
./install.sh ~/repositories/mi-proyecto --stack nestjs --stack react
```

Ambos son idempotentes: no pisan nada que ya exista. Para actualizar un proyecto a la última versión del kit, volvé a correrlo con `--force`.

Opciones: `--stack <nombre>` (repetible), `--force`, `--ref <branch|tag>` (solo bootstrap).

---

## El modelo: 4 capas

Lo importante no son los archivos, es **dónde va cada cosa**. Meter todo en skills es el error más común.

| Capa | Dónde | Por qué ahí |
|---|---|---|
| **Enforcement** | `.claude/hooks/` | Un skill lo invoca el modelo → puede no dispararse. Un hook corre siempre. Si la regla es innegociable, va acá |
| **Procedimientos** | `.claude/skills/` con `disable-model-invocation: true` | Los disparás vos con `/nombre`. No querés que Claude decida solo abrir un PR |
| **Conocimiento de diseño** | `.claude/skills/` con `paths:` | Carga **solo** cuando se tocan archivos que matchean. SOLID de React no ocupa contexto si estás en el backend |
| **Hechos del proyecto** | `CLAUDE.md` | Se carga en cada prompt → costo fijo. Solo hechos. Máx ~80 líneas |

**Regla práctica:** lo explicaste dos veces → skill. Te dolió que Claude lo ignore → hook. Es un dato que no cambia → `CLAUDE.md`.

---

## Qué incluye

### Hooks (se cumplen siempre)

| Hook | Qué bloquea |
|---|---|
| `guard-git.sh` | `git push` (escape: `CLAUDE_ALLOW_PUSH=1`) y `git commit` directo sobre `main`/`master` |
| `guard-secrets.sh` | Escribir sobre `.env*`, `*.pem`, `*.key`, `id_rsa`, `credentials*`. Las plantillas `.example`/`.template` sí pasan |
| `typecheck-changed.sh` | Nada: corre `tsc --noEmit` tras cada edición de `.ts`/`.tsx` y devuelve los errores a Claude |

### Skills

**Procedimientos** — los invocás vos:

| Skill | Qué hace |
|---|---|
| `/spec <desc>` | Escribe `docs/specs/<slug>/{proposal,design,tasks}.md` antes de codear |
| `/feature-start <slug>` | Branch desde `main` actualizado, con prefijo `feat/`·`fix/`·`chore/` |
| `/tdd <qué>` | Ciclo red-green-refactor, con el fallo del test verificado antes de implementar |
| `/refactor <qué>` | Refactor con red de seguridad, pasos chicos, revert ante rojo |
| `/commit` | Conventional Commits, solo lo staged, nunca pushea |
| `/pr` | Abre PR con plantilla, previa confirmación explícita |
| `/review-design` | Audita el diff contra SOLID en un subagente aparte |

**Conocimiento** — cargan solos según el archivo que estés tocando:

| Skill | Se activa en |
|---|---|
| `design-principles` | `*.ts`, `*.tsx`, `*.js`, `*.py`, `*.go` |
| `nestjs-architecture` | `*.controller.ts`, `*.service.ts`, `*.module.ts`, `dto/**` |
| `react-architecture` | `*.tsx`, `hooks/**`, `components/**`, `api/**` |

### Agents

Corren en su propio contexto, no consumen el de tu sesión.

- `design-reviewer` — audita estructura: SRP, acoplamiento, fugas de capa, abstracción prematura
- `spec-auditor` — compara el código contra el spec y detecta scope creep

---

## Estructura

```
claude-kit/
├── bootstrap.sh       # instala desde GitHub, sin clonar
├── install.sh         # instala desde un clon local
├── template/          # se copia a todos los proyectos
│   ├── CLAUDE.md
│   ├── gitignore.snippet
│   └── .claude/{settings.json,hooks,agents,skills}
├── stacks/            # overlays opcionales
│   ├── nestjs/
│   └── react/
└── docs/
    ├── decisions.md   # por qué template y no plugin; por qué no OpenSpec
    └── authoring.md   # cómo escribir y auditar skills
```

---

## Después de instalar

1. Completá los `<placeholders>` y `TODO` de `CLAUDE.md` — las secciones de stack ya vienen agregadas al final
2. Ajustá los comandos permitidos en `.claude/settings.json`
3. Confirmá que el `.gitignore` **no** tenga `.claude` a secas — eso ignoraría los skills y hooks que querés commitear

## Mantenimiento

Auditá los skills una vez por mes: si no disparaste uno en 30 días, borralo. Un kit de 8–12 skills que usás vale más que uno de 30 que no.

Los cambios se hacen acá y se re-instalan con `--force`. Los proyectos no editan su copia — si algo hay que cambiar, se cambia en el kit.
