# AGENTS.md

## Project summary
- NestJS 12 backend with strict TypeScript, Node ESM (`type: module`, NodeNext imports), and Vitest.
- The application is currently a starter scaffold; domain data is modeled in [documents/chama-db.sql](documents/chama-db.sql).
- Implement features by module/controller/service boundaries rather than expanding `AppModule` or the two existing app classes unnecessarily.

## Essential commands
- Install: `npm install`
- Development: `npm run start:dev`
- Debug: `npm run start:debug`
- Build: `npm run build`
- Unit tests: `npm run test`
- Watch tests: `npm run test:watch`
- E2E tests: `npm run test:e2e`
- Coverage: `npm run test:cov`
- Lint: `npm run lint`
- Format changed source and tests: `npm run format`

## Code conventions
- Use `.js` extensions in relative TypeScript imports because the project uses NodeNext module resolution (for example, `./app.module.js`).
- Use single quotes and trailing commas, as configured in `.prettierrc`.
- Preserve strict TypeScript settings and avoid weakening compiler options.
- Use NestJS dependency injection: mark services `@Injectable()` and register modules/controllers/providers in the owning module.
- Keep HTTP concerns in controllers and business logic in injectable services.
- Never leave floating promises; oxlint enforces `typescript/no-floating-promises`.
- Add or update tests for behavior changes. Unit specs belong beside source as `*.spec.ts`; E2E specs belong under `test/` and match `*.e2e-spec.ts`.

## Testing
- Vitest globals are enabled and test TypeScript uses the workspace aliases from `tsconfig.json`.
- Unit test discovery is `**/*.spec.ts`; E2E discovery is `**/*.e2e-spec.ts` via separate configs.
- When creating Nest testing modules, provide the real provider graph or explicit mocks and close E2E applications in `afterEach`.

## Domain model
- Treat [documents/chama-db.sql](documents/chama-db.sql) as the source of record for MySQL entities, enums, unique constraints, indexes, and foreign keys while implementation is developed.
- Preserve financial invariants and auditability: use explicit statuses, transaction boundaries for money movements, and audit/outbox records where the schema defines them.
- Special cases include exactly one target (`obligationId` or `fineId`) for `PaymentAllocations`, polymorphic `TransactionReversals.transactionId`, and `OutboxEvents` as the BullMQ publishing outbox—not a financial transaction table.
- Do not assume database access or environment setup exists; inspect configuration before introducing an ORM or database integration.

## Key paths
- `src/main.ts`: application bootstrap and port configuration.
- `src/app.module.ts`: root Nest module and registration point.
- `src/app.controller.ts` / `src/app.service.ts`: starter HTTP endpoint and service.
- `test/app.e2e-spec.ts`: starter E2E HTTP test.
- `documents/chama-db.sql`: planned database schema.
- `package.json`: scripts and framework/test dependencies.
