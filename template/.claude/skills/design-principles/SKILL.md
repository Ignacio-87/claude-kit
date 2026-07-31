---
name: design-principles
description: Principios de diseño (SOLID) aplicados al código que se está escribiendo. Conocimiento de fondo, no un comando.
user-invocable: false
paths: "**/*.ts, **/*.tsx, **/*.js, **/*.jsx, **/*.py, **/*.go"
---

# Principios de diseño

Aplicá esto mientras escribís o modificás código. Son heurísticas, no leyes: si romper una simplifica el código, rompela y decí por qué.

## SRP — una razón para cambiar

Un módulo debería cambiar por **una** sola razón. El test práctico: si dos áreas distintas del negocio pueden forzar un cambio en el mismo archivo, tiene dos responsabilidades.

| Olor | Arreglo |
|---|---|
| Un service que consulta la DB, aplica reglas de negocio **y** formatea la respuesta HTTP | Separar en repository / service / controller |
| Un componente que hace fetch, maneja estado de carga y renderiza | Extraer el fetch+estado a un hook, dejar el componente solo con presentación |
| Un archivo `utils.ts` que va creciendo | Es un cajón de sastre. Partilo por dominio |

## OCP — abierto a extensión, cerrado a modificación

Si agregar un caso nuevo te obliga a editar un `switch` existente en cinco lugares, el diseño no está extendiendo: está parcheando.

Arreglo: mapa de estrategias / registro de handlers. Agregar un caso = agregar una entrada, no editar la condicional.

**Pero:** no abstraigas por adelantado. Con dos casos, un `if` está bien. Recién en el tercero aparece el patrón real. Abstraer temprano suele producir la abstracción equivocada, y una abstracción equivocada cuesta más que la duplicación.

## LSP — las implementaciones cumplen el contrato

Si una implementación de una interfaz tira `NotImplementedError`, endurece precondiciones o devuelve `null` donde las otras devuelven un valor, la abstracción está mal cortada.

## ISP — interfaces chicas

Mejor tres interfaces de dos métodos que una de seis. Quien consume no debería depender de métodos que no usa. En TypeScript esto suele significar aceptar el tipo más chico que te sirve, no la entidad entera:

```ts
// no: acopla a toda la forma de Order
function formatTotal(order: Order): string

// sí: depende solo de lo que usa
function formatTotal(input: { total: number; currency: string }): string
```

## DIP — dependé de abstracciones

La lógica de negocio no debería importar directamente el driver de la DB, el cliente HTTP ni el SDK del proveedor. Definí la interfaz **donde se consume**, inyectá la implementación desde afuera.

Beneficio real: podés testear la lógica sin levantar infraestructura. Si para testear un service necesitás una DB corriendo, DIP está roto.

## Reglas transversales

- **Composición sobre condicionales.** Un componente o función con cinco flags booleanos que cambian su comportamiento son en realidad varias funciones disfrazadas de una.
- **Hacé explícitas las dependencias.** Pasalas por parámetro o constructor. Los imports de singletons y el estado global son dependencias escondidas que aparecen recién cuando escribís el test.
- **Nombrá por intención, no por implementación.** `retryableFetch` > `fetchWithLoop`.
- **Errores tipados en los bordes.** Falla fuerte y temprano en la entrada; adentro asumí datos válidos.
- Antes de agregar una capa de indirección, preguntate qué cambio futuro concreto la justifica. Si no sabés nombrarlo, no la agregues.
