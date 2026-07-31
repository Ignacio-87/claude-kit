<!-- claude-kit:nestjs -->
## Backend (NestJS)

- Capas: `controller → service → repository`. Las dependencias apuntan hacia adentro.
- Errores conocidos: `HttpException` con body `{ code, message }`.
- Env vars: todas tipadas en el módulo de config. Prohibido `process.env` suelto en services.
- ⚠️ **Cambios de schema en producción requieren confirmación humana explícita.**

Comandos:
```bash
npm run build         # TODO: ajustar
npm run test          # TODO: ajustar
npx tsc --noEmit      # typecheck
```
<!-- /claude-kit:nestjs -->
