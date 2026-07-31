---
name: react-architecture
description: Convenciones de arquitectura para frontend React + TypeScript — separación de responsabilidades, hooks, estado.
user-invocable: false
paths: "**/*.tsx, **/hooks/**, **/components/**, **/pages/**, **/api/**"
---

# Arquitectura React

## Las cuatro responsabilidades

Mantenelas separadas. Cuando un archivo hace las cuatro, cada cambio lo toca entero.

| Responsabilidad | Dónde vive |
|---|---|
| **UI** — cómo se ve | Componentes de presentación. Reciben props, devuelven JSX |
| **Estado** — qué está pasando | Hooks (`useX`) o el store |
| **Lógica de negocio** — las reglas | Funciones puras en módulos aparte. Sin imports de React |
| **Acceso a API** — de dónde salen los datos | Capa `api/`, un módulo por dominio |

Test práctico: **la lógica de negocio tiene que poder testearse sin montar un componente.** Si para probar un cálculo de precio necesitás renderizar, está en el lugar equivocado.

## Componentes

- Un componente hace una cosa. Si el nombre necesita un "y", son dos componentes.
- Composición sobre condicionales: cinco props booleanas que cambian el render son cinco componentes disfrazados de uno.
- Preferí `children` y slots antes que props de configuración que se acumulan.
- Componente que pasa de ~150 líneas: buscá qué extraer. Casi siempre hay un hook adentro esperando salir.

## Hooks

- Un hook, una responsabilidad. Si trae datos del servidor, no maneja además el estado del modal.
- Extraé a un hook cuando la misma combinación de estado + efecto aparece en dos componentes. **En dos, no en uno** — con uno no sabés todavía cuál es la abstracción correcta.
- Los hooks devuelven datos y acciones, nunca JSX.
- Arrays de dependencias completos y honestos. Si te pelea el linter, el problema casi siempre es que el efecto hace de más.

## Estado

Elegí el alcance más chico que funcione:

1. Local (`useState`) — solo un componente lo necesita
2. Levantado al padre — pocos hermanos lo comparten
3. Context — muchos, a distintas profundidades, y cambia poco
4. Store / cache de servidor — estado del servidor, o global de verdad

**Estado del servidor no es estado de la app.** Datos que vienen de la API quieren cache, revalidación y estados de carga — no un `useState` copiando el response.

## Acceso a API

- Los componentes no llaman `axios`/`fetch` directamente. Van contra la capa `api/`.
- Un módulo por dominio (`api/users.ts`), con tipos de request y response.
- El manejo transversal de errores (401, retry, toast) vive en el interceptor del cliente, no repetido en cada llamada.

## TypeScript

- Nada de `any`. Si de verdad no hay tipo, `unknown` y estrechá.
- Tipá las props explícitamente. `React.FC` no aporta y complica los genéricos.
- Derivá tipos de la fuente de verdad (`type Status = typeof STATUSES[number]`) en vez de duplicar uniones de strings.
