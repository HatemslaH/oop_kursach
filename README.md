# oop_kursach — «Военкомат» (тема 22, СПбГУАП)

Настольное Flutter-приложение по классовой модели курсового проекта ООП.

## Запуск

```bash
flutter pub get
dart run build_runner build
copy .env.example .env   # Windows
flutter run -d windows
```

## Переменные окружения (`.env`)

| Переменная | Описание |
|------------|----------|
| `DB_PATH` | Файл SQLite в папке проекта (по умолчанию `.data/commissariat.db`) |
| `CLEAR_DATABASE_ON_START` | `true` — удалить БД при старте |
| `SEED_DATABASE` | `true` — загрузить демо-данные, если БД пуста |

Папки `.data/` и `artifacts/screenshots/` в `.gitignore`.

## Тесты

```bash
flutter test
flutter test integration_test -d windows
```

Скриншоты сценариев сохраняются в `artifacts/screenshots/<папка_сценария>/` (см. `artifacts/screenshots/README.md`).

## Архитектура

- `lib/domain` — сущности и перечисления по методичке
- `lib/application` — `DataStore`, `MedicalBoard`, `AssignmentService`, `CommissariatRegistry`
- `lib/data` — Drift/SQLite, seed, bootstrap
- `lib/ui` — `MainWindow`, панели и диалоги (только через фасад)
