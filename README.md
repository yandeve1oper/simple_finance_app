# Personal Finance Tracker

A Flutter application for tracking income and expenses with category-based statistics, persistent storage, and light/dark theme support.

## Getting Started

```bash
# Install dependencies
flutter pub get

# Generate code (Hive adapters + Freezed models)
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run

# Run tests
flutter test
```

## Architecture

The project follows **Clean Architecture** with three layers:

```
lib/
├── core/              # Router, theme, DI, services, utilities
├── common/            # Shared domain (entities, repositories, use cases) + data layer
└── features/
    ├── transactions/  # Transaction list, add/edit form
    └── statistics/    # Charts and summary cards
```

Each layer has a clear responsibility:

- **Domain** (`entities`, `repositories`, `use_cases`) — business logic with no framework dependencies. Repository interfaces use `abstract interface class`. Each use case wraps a single repository method.
- **Data** (`data_sources`, `models`, `repositories`) — Hive for transactions, SharedPreferences for theme. Models handle serialization; repositories wrap data sources and return `Result<T>`.
- **Presentation** (`cubits`, `pages`, `widgets`) — BLoC/Cubit for state management. Cubits are scoped at the route level via `BlocProvider` in GoRouter, not globally.

### Key Decisions

**Local cubits over global.** `TransactionsCubit`, `StatisticsCubit`, and `TransactionFormCubit` are created at route level. The repository acts as the single source of truth with a broadcast stream — cubits subscribe on creation and receive updates reactively. This avoids unnecessary global state and makes cubit lifecycle tied to route visibility.

**Separate `TransactionFormCubit`.** Add/edit pages use a dedicated small cubit (only `addTransaction`/`updateTransaction` + status tracking) instead of sharing `TransactionsCubit`. This keeps responsibilities focused and avoids complexity with `parentNavigatorKey` + `ShellRoute` BlocProvider scoping.

**`Result<T>` over exceptions.** All repository methods return `Result<T>` — a simple wrapper with `data`, `errorMessage`, and `errorCode`. This makes error handling explicit at the call site without try/catch chains.

**Hive over SQLite.** Hive is simpler to set up for key-value storage of a single entity type. No SQL schema management needed. DB versioning with automatic migration (delete-and-recreate) handles model changes.

**Enum values stored as strings.** Transaction type and category enums are persisted as `.name` strings rather than integer indices. This is resilient to enum reordering.

**`async*` stream with cache replay.** `TransactionRepository.transactionsStream` uses an `async*` getter that yields the current cache (if loaded) before forwarding the broadcast stream. This ensures late subscribers (like `StatisticsCubit`) receive current data without requiring a separate load trigger.

## Tech Stack

| Package | Purpose |
|---------|---------|
| `flutter_bloc` | State management (Cubit) |
| `go_router` | Declarative routing with ShellRoute for bottom nav |
| `hive_ce` / `hive_ce_flutter` | Local persistence for transactions |
| `shared_preferences` | Theme mode persistence |
| `get_it` | Dependency injection |
| `freezed_annotation` | Immutable data models with code generation |
| `fl_chart` | Pie charts for category-based statistics |
| `flutter_form_builder` / `form_builder_validators` | Form handling with composable validation |
| `equatable` | Value equality for entities and states |
| `uuid` | Transaction ID generation |
| `mocktail` | Mocking in unit tests |

## Tests

25 unit tests covering all 4 cubits:

- **ThemeCubit** (5) — init from saved preference, fallback to system, toggle dark/light, persistence call
- **TransactionsCubit** (10) — stream subscription, load success/error, CRUD operations, type filter, date range filter, computed getters (balance, income, expense)
- **TransactionFormCubit** (5) — initial state, add success/error, update success/error
- **StatisticsCubit** (4) — stream subscription, data mapping, multiple emissions, cleanup on close

Tests use `flutter_test` + `mocktail` (without `bloc_test` due to `analyzer` version conflicts with code generation packages, I didn't have time to fix it).

## Trade-offs & Shortcuts

- **No pagination.** Transaction list loads all items at once. Fine for personal use, but would need pagination for large datasets.
- **Delete-and-recreate migration.** Hive DB versioning drops all data on schema change. Acceptable for this scope; a production app would need incremental migrations.
- **No search.** Filtering by type and date range is supported, but there's no text search on notes.
- **Minimal error UI.** Errors are shown via `SnackBar`. A production app might have dedicated error states with retry actions.

## What I Would Improve

- **Widget tests** — test key screens with `WidgetTester` and mocked cubits
- **Pagination** with infinite scroll for the transactions list
- **Incremental Hive migrations** instead of delete-all
- **Monthly/weekly grouping** of transactions in the list
- **Export to CSV** functionality
- **Recurring transactions** support
- **Budget goals** per category with progress tracking

## Time Spent

~3 hours 45 minutes
