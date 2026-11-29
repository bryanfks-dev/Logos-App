---
trigger: always_on
---

# Architecture & Data Flow

## Layer Flow (`Controller -> Service -> Repository / Gateway`)

- Enforce a strict unidirectional dependency and data flow across application layers:
  `UI (Widgets / Screens) -> Controller (Riverpod Notifiers) -> Service -> Repository / Gateway`
- **Controllers** (`lib/presentation/providers/`): Scoped **per screen** (one controller per screen), managing UI-facing Riverpod state and handling user actions by delegating business workflows to services. Controllers must never access databases, `SharedPreferences`, `FlutterSecureStorage`, HTTP clients, or platform plugins directly.
- **Services** (`lib/core/services/`): Scoped **per model** (one service per domain model/aggregate), encapsulating domain logic, orchestration, validation, and coordination across one or more repositories and/or gateways. Services must not depend on Flutter UI (`BuildContext`, widgets) or Riverpod `Ref`.
- **Repositories** (`lib/infrastructures/database/repositories/`, `lib/infrastructures/storage/`): Encapsulate local persistence (SQLite/Froom DAOs, `SharedPreferences`, `FlutterSecureStorage`) behind domain-oriented methods and models.
- **Gateways** (`lib/infrastructures/`): Encapsulate external I/O and third-party boundaries (remote sync APIs, network clients, device/platform integrations).

## Layer Boundaries

- Never skip layers: UI widgets must not call services, repositories, or gateways directly; controllers must not bypass services to call repositories or gateways directly.
- Screens must access and invoke controllers **only through Riverpod dependency injection** (`ref.watch` / `ref.read` on the controller's provider)—never instantiate controllers directly or pass controller instances manually.
- Keep infrastructure details (SQL queries, storage keys, HTTP payloads, serialization formats) inside repositories and gateways—never leak them into services, controllers, or UI widgets.

## Riverpod Dependency Injection

- Expose and inject every layer—**Repositories**, **Gateways**, **Services**, and **Controllers**—through Riverpod providers so each layer can be overridden and unit-tested in isolation.
- Never instantiate dependencies (`Repository`, `Gateway`, `Service`, `SharedPreferences`, `FlutterSecureStorage`, DAOs, or HTTP clients) directly inside controllers, services, or widgets; always receive them via constructor injection (for services, repositories, and gateways) or `ref.watch` / `ref.read` (for Riverpod providers and controllers).
- Keep Riverpod (`Ref`, `Provider`, `Notifier`) confined to the provider/controller layer (`lib/presentation/providers/`) and UI consumers; pass plain dependencies into services, repositories, and gateways via their constructors.
