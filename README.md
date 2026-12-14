<p align="center">
  <a href="http://nestjs.com/" target="blank"><img src="https://nestjs.com/img/logo-small.svg" width="120" alt="Nest Logo" /></a>
</p>

# Chama Financial Management Backend

A NestJS REST API for digital financial management and accountability in informal savings groups (chamas). The system supports group administration, membership, contributions, payments, payouts, loans, fines, funds, notifications, audits, and transaction reversals.

The implementation currently contains the NestJS starter application. The system design and MySQL schema are the reference documents for feature development.

## System design

The application follows a three-tier architecture:

- **Presentation:** Angular frontend
- **Application:** NestJS REST API
- **Data:** MySQL 8
- **Background processing:** Redis and BullMQ

```mermaid
flowchart LR
    Angular[Angular frontend] -->|HTTPS / REST| API[NestJS backend]
    API --> MySQL[(MySQL 8)]
    API --> Redis[(Redis / BullMQ)]
    Redis --> Worker[Background worker]
    Worker --> Providers[SMS / Email / M-Pesa]
```

Supporting design documents:

- [Chama system design](documents/Chama%20System%20Design.odt)
- [MySQL database schema](documents/chama-db.sql)

## Core capabilities

- Register users and manage account status
- Create chamas and configure operating models
- Assign membership roles within each chama
- Create participation names for member seats
- Define contribution cycles and obligations
- Record, verify, and allocate payments
- Conduct and preserve Kura payout draws
- Manage payouts, fines, loans, repayments, funds, and fund transactions
- Publish announcements and notifications
- Record audit history and controlled transaction reversals
- Process notifications and scheduled work asynchronously

## Operating models

The database supports the following chama operating models:

- `MERRY_GO_ROUND`
- `TABLE_BANKING`
- `HYBRID`
- `MEETING_DAY_PAYOUT`
- `OTHER`

## Access control

Roles are assigned through a user's membership in a specific chama. A user can therefore have a different role in each group.

| Role | Responsibility |
|---|---|
| System Administrator | System configuration and support |
| Chairperson | Oversees operations and authorised approvals |
| Treasurer | Records and manages financial transactions |
| Secretary | Maintains records, meetings, and announcements |
| Prefect | Monitors attendance and compliance |
| Member | Views personal records and obligations |

Permissions must be enforced in the NestJS backend. Backend ownership checks are required even when corresponding controls are hidden in the Angular frontend.

## Application modules

Planned NestJS modules include:

- Authentication and user management
- Chama and membership management
- Participation names and contribution cycles
- Contributions and payments
- Payment allocations and Kura management
- Payouts, fines, and repayments
- Loans and funds
- Fund transactions and announcements
- Audit logs and transaction reversals
- Notifications and background event processing

## Database

The MySQL schema contains 23 tables covering identity, participation, contributions, payments, payouts, loans, fines, funds, communication, accountability, and background events.

Key relational concepts:

- A user belongs to multiple chamas through memberships.
- A membership may have multiple participation names.
- A participation name owns contribution obligations.
- A payment may allocate to obligations or fines.
- A chama may contain multiple funds.
- A fund can contain multiple transactions.
- A member may receive multiple loans.
- A loan may have multiple repayments.
- A Kura draw contains ordered participation-name positions.
- A notification may generate delivery attempts across channels.

Import the schema into MySQL 8:

```bash
mysql -u <user> -p <database_name> < documents/chama-db.sql
```

The schema uses foreign keys, unique constraints, indexes, `BIGINT` identifiers, and `DECIMAL(12,2)` monetary values. Financial operations must use database transactions and controlled status transitions.

## Technology

- Node.js / TypeScript
- NestJS 12
- Vitest and Supertest
- Oxlint
- Prettier
- MySQL 8
- Redis and BullMQ
- Angular (separate frontend)

## Requirements

- Node.js 24 or a compatible current release
- npm
- MySQL 8 for database-backed features
- Redis for background jobs when worker processing is enabled

## Installation

```bash
npm install
```

## Running the application

```bash
npm run start
```

Watch mode:

```bash
npm run start:dev
```

The server listens on `PORT`, or port `3000` when it is not set:

```bash
PORT=3000 npm run start:dev
```

Production build and execution:

```bash
npm run build
npm run start:prod
```

## Testing

```bash
# Unit tests
npm run test

# Unit tests in watch mode
npm run test:watch

# E2E tests
npm run test:e2e

# Coverage
npm run test:cov
```

Vitest discovers `*.spec.ts` unit files and `*.e2e-spec.ts` E2E files through separate configurations. E2E tests should initialise and close an actual Nest application.

## Code quality

```bash
npm run lint
npm run format
npm run build
```

The project uses strict TypeScript, NodeNext module resolution, and `.js` extensions in relative imports. Prettier uses single quotes and trailing commas.

## Financial integrity rules

- Do not treat financial records as ordinary editable records.
- Use database transactions for related money movements.
- Allocate payments explicitly; a `PaymentAllocation` can target an obligation or a fine, as constrained by the schema.
- Preserve the original audit trail and create a reversal record for corrections.
- Store polymorphic reversal identifiers according to `TransactionReversals.transactionType`.
- Use `OutboxEvents` for reliable asynchronous publishing; it is not a financial transaction table.
- Reconcile external payment references and use idempotency for repeat submissions.
- Keep role and chama membership checks in backend services and guards.

## Project structure

```text
src/
  main.ts                 Application bootstrap
  app.module.ts           Root Nest module
  app.controller.ts       Starter HTTP controller
  app.service.ts          Starter application service
  app.controller.spec.ts  Starter unit test
test/
  app.e2e-spec.ts         Starter E2E test
documents/
  chama-db.sql            MySQL schema
  Chama System Design.odt System design reference
```

## License

UNLICENSED — private project repository.
