---
name: nestjs-architecture
description: Convenciones de arquitectura para backend NestJS — capas, DTOs, errores, módulos.
user-invocable: false
paths: "**/*.controller.ts, **/*.service.ts, **/*.module.ts, **/*.repository.ts, **/dto/**, **/schemas/**"
---

# Arquitectura NestJS

## Capas

```
controller  →  service  →  repository
   HTTP        negocio      persistencia
```

- **Controller**: parsea el request, valida vía DTO, delega, mapea la respuesta. Sin lógica de negocio. Si tiene un `if` sobre datos del dominio, ese `if` va al service.
- **Service**: la lógica. No conoce `Request`, `Response` ni códigos HTTP.
- **Repository**: el acceso a datos. Es lo único que toca el ODM/ORM.

**Regla de flujo:** las dependencias apuntan hacia adentro. Un service nunca importa nada de la capa HTTP.

## DTOs

- Un DTO por operación de entrada, con decoradores de `class-validator`.
- `ValidationPipe` con `whitelist: true` y `forbidNonWhitelisted: true` — lo que no está declarado, se rechaza.
- **Nunca devuelvas la entidad de la base tal cual.** Mapeá a un DTO de salida: si no, cualquier campo que agregues al schema se filtra a la API sin que lo decidas.

## Errores

Errores conocidos: `HttpException` con body estructurado, para que el cliente pueda ramificar sin parsear strings.

```ts
throw new HttpException({ code: 'RESOURCE_NOT_FOUND', message: 'No existe el recurso' }, 404);
```

- El `code` es estable y lo consume el frontend. El `message` es para humanos y puede cambiar.
- Errores inesperados: dejá que suban al exception filter. No los envuelvas en un `try/catch` que los convierte en 500 genéricos y pierde el stack.

## Módulos

- Un módulo por dominio (`UsersModule`, `BillingModule`), no por tipo técnico (`ServicesModule`).
- Exportá solo lo que otros módulos necesitan de verdad.
- Dependencias circulares entre módulos = los límites están mal cortados. `forwardRef` es un parche, no una solución.

## Config

- Todas las env vars tipadas en un único lugar de config. Prohibido `process.env.FOO` desperdigado por los services.
- Validá la config **al arrancar**, no en el primer request que la usa.

## Persistencia (Mongoose / TypeORM)

⚠️ **Cambios de schema en apps en producción: confirmá con el humano antes de tocar.**

Antes de modificar un schema, respondé estas cuatro:
1. ¿Qué colecciones/tablas afecta?
2. ¿Hay documentos existentes que necesitan migración?
3. ¿El campo nuevo es opcional o necesita default para los registros viejos?
4. ¿Cuál es el plan de rollback?

Que la base sea schemaless **no** hace que el cambio sea seguro. Agregar un campo `required`, cambiar un default o alterar un índice puede rechazar o corromper datos que ya están.

## Testing

- Los services se testean con los repositories mockeados. Si necesitás una DB corriendo para testear lógica de negocio, las capas están mal separadas.
- Los controllers se testean con el service mockeado — lo que probás es el mapeo, no el negocio.
