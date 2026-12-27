# tickd

A todo app built with Flutter, in clean architecture. One codebase, running on iOS, Android and the browser.

**[Live demo](https://mahmoud38927.github.io/flutter-clean-architecture-todo/)**

![The task list](docs/screenshot.jpg)

---

## What it does

- Add a task with a title, optional notes, an optional due date and a priority.
- Edit any task.
- Tick a task off, untick it.
- Delete a task, with an undo for a few seconds.
- Filter the list: all, active, done.
- Overdue tasks are marked.
- Light, dark, or follow the system.
- Everything survives closing the app and reloading the tab.

## What it does not do

No accounts, no sync, no backend, no notifications, no subtasks, no tags, no search. Those are deliberate, not unfinished — see [Decisions](#decisions).

---

## Stack

| | |
|---|---|
| Framework | Flutter, Material 3 |
| State | Cubit (`flutter_bloc`) |
| Theme | ThemeMode, persisted in Hive |
| Storage | Hive |
| Errors | `Either<Failure, T>` from `fpdart` |
| Injection | `get_it` |
| Dates | `intl` |
| IDs | `uuid` |

---

## Architecture

Three layers, and the dependency arrow only points one way: **presentation → domain ← data**.

```
lib/
├── main.dart                 opens Hive, registers dependencies, runApp
├── core/
│   ├── constants/            box name, schema key, app version
│   ├── di/                   get_it registrations
│   ├── error/                Failure, StorageFailure
│   ├── router/               splash and task routes
│   └── theme/                light and dark ThemeData
└── features/
    ├── splash/
    │   └── presentation/     SplashScreen
    └── tasks/
        ├── domain/           TaskEntity, TaskPriority, TaskFilter,
        │                     TaskRepository (interface), use cases
        ├── data/             TaskModel, TaskLocalDataSource,
        │                     TaskRepositoryImpl
        └── presentation/     TaskCubit, TaskState, screens, widgets
```

**domain** holds the entity, the repository contract and the use cases. It imports nothing from Flutter and does not know Hive exists.

**data** implements the contract. It is the only layer that knows about boxes, maps and the `due_date` key.

**presentation** holds the Cubit, the state, the screens and the widgets. It talks to use cases, never to the repository and never to storage.

The payoff on an app this size is not the file count. It is that swapping Hive for something else, or adding a remote source later, changes the data layer and nothing else moves.

Errors do not travel as exceptions across layers. The repository catches whatever the storage throws and returns `Left(StorageFailure(...))`; the Cubit folds the result and decides what the screen shows.

---

## Run it

```bash
flutter pub get
flutter run                 # phone or emulator
flutter run -d chrome       # browser
```

## Deploy the web build

Pushing to `main` builds and publishes through GitHub Actions (`.github/workflows/deploy.yml`). For it to work, the repository must be **public** and Pages must be set to **Source: GitHub Actions** in Settings → Pages.

The workflow uses `--base-href /<repo-name>/`, which makes the site work from a subpath instead of a blank white page.

---

## Decisions

**Hive, not sqflite or Drift.** The demo has to run in a browser. `sqflite` is a native plugin with no web support; Hive's box becomes IndexedDB on web and a small file on mobile, from the same code. If you would rather learn SQL, Drift with its web worker is the swap, and the repository interface is the only file that changes.

**Cubit, not Bloc.** One feature, no event transformers. Converting is a change to `TaskCubit` alone.

**Local only, no backend.** A backend turns a weekend project into a month of auth, hosting and sync. The value here is the architecture and the live demo, not a server.

**Hand-written `toMap` / `fromMap`, no code generation.** Seven fields, no `build_runner`, no generated files in the repo. Faster to read, faster to change.

---

## Notes

The web demo stores tasks in your browser. Each visitor has their own data, and clearing site data clears it.
