# Bachat App Flutter Starter

Production-ready Flutter starter template using BLoC, clean architecture, feature-first modules, dependency injection, typed routing, responsive UI, and reusable core services.

## Architecture

The project follows a feature-based clean architecture:

```text
lib/
├── config/        # Environment and theme configuration
├── core/          # Cross-cutting infrastructure: DI, network, errors, services
├── features/      # Product features grouped by business capability
├── routes/        # go_router route definitions and route names
├── shared/        # Reusable widgets and shared presentation utilities
└── main.dart      # App bootstrap
```

Each feature should use this structure:

```text
features/example/
├── bloc/          # Events, states, and BLoCs
├── data/          # API services, DTOs/models, repository implementations
├── domain/        # Entities, repository contracts, use cases
└── presentation/  # Pages and feature widgets
```

## State Management Flow

UI widgets dispatch BLoC events. The BLoC calls a use case, the use case depends on a domain repository contract, and the data repository implementation talks to API/cache services.

```text
Page -> Bloc Event -> Bloc -> UseCase -> Repository Contract -> Repository Impl -> ApiService
```

The Auth example includes:

- `features/auth/presentation/pages/login_page.dart`
- `features/auth/bloc/login_bloc.dart`
- `features/auth/bloc/login_event.dart`
- `features/auth/bloc/login_state.dart`
- `features/auth/domain/usecases/login_usecase.dart`
- `features/auth/domain/repositories/auth_repository.dart`
- `features/auth/data/repositories/auth_repository_impl.dart`
- `features/auth/data/datasources/auth_api_service.dart`
- `features/auth/data/models/user_model.dart`

## Dependency Injection

DI is configured in `lib/core/di/injection.dart` using `get_it`. Classes are annotated with `injectable` annotations so the project can move to generated registration when desired.

Current setup is manual to ensure the app runs immediately after:

```bash
flutter pub get
flutter run
```

To enable generated injectable wiring later, add `build_runner` and `injectable_generator`, create injectable modules for async dependencies, then generate:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Core Services

- `ApiClient`: Dio configuration, base URL, timeouts, and HTTP logs.
- `NetworkInfo`: Connectivity checks and connectivity stream.
- `LoggerService`: Central logger wrapper.
- `LocalStorageService`: SharedPreferences wrapper.
- `BaseRepository`: Converts exceptions into `Result<T>` failures.
- `AppEnvironment`: Dev, staging, and production environment config.
- `AppTheme`: Material 3 light and dark themes.

## How To Add A New Feature

1. Create `lib/features/<feature_name>/` with `bloc`, `data`, `domain`, and `presentation`.
2. Add domain entities and repository contracts in `domain/`.
3. Add API services, models, and repository implementations in `data/`.
4. Add use cases for business actions in `domain/usecases/`.
5. Add events, states, and BLoCs in `bloc/`.
6. Register new dependencies in `core/di/injection.dart`.
7. Add routes in `routes/app_router.dart`.
8. Build pages/widgets in `presentation/` using shared widgets where possible.

## Packages

- `flutter_bloc`
- `equatable`
- `dio`
- `get_it`
- `injectable`
- `go_router`
- `flutter_screenutil`
- `cached_network_image`
- `shared_preferences`
- `flutter_svg`
- `logger`
- `connectivity_plus`

## TODO Before Production

- Replace demo Auth response with the real login endpoint.
- Add token persistence and authenticated Dio interceptors.
- Add route guards for protected screens.
- Add localization if the product supports multiple languages.
- Add integration tests for critical flows.
- Add CI commands for `flutter analyze` and `flutter test`.
