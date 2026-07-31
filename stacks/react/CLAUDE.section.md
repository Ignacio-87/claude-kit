<!-- claude-kit:react -->
## Frontend (React + TypeScript)

- Cuatro responsabilidades separadas: UI / estado / lógica de negocio / acceso a API.
- La lógica de negocio se testea sin renderizar. Si no se puede, está en el lugar equivocado.
- Los componentes no llaman `fetch`/`axios` directo: van contra la capa `api/`.
- TypeScript strict, sin `any`.

Comandos:
```bash
npm run dev           # TODO: ajustar
npm run build         # TODO: ajustar
npx tsc --noEmit      # typecheck
```
<!-- /claude-kit:react -->
