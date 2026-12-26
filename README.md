# oop_kursach — «Военкомат» (тема 22, СПбГУАП)

Настольное Flutter-приложение по классовой модели курсового проекта ООП.

## Подготовка

Требуются Flutter 3.47 или новее и Dart 3.13 или новее. Для Linux нужны Clang, CMake, Ninja, pkg-config и заголовки GTK 3. Для Windows нужна Visual Studio с компонентами разработки классических приложений на C++. Проверьте окружение командой `flutter doctor -v`.

Выполните команды из корня проекта. Если файл `.env` уже есть, сохраните его настройки.

### Linux, включая Hyprland

```bash
cp -n .env.example .env
flutter pub get
dart run build_runner build
flutter run -d linux --release
```

Для разработки с горячей перезагрузкой используйте `flutter run -d linux`. В этом режиме при запуске в Hyprland возможна задержка первого кадра.

В Hyprland приложение по умолчанию использует XWayland, если он доступен. Это устраняет мерцание при изменении размера окна. Если при дробном масштабировании текст выглядит размытым, можно запустить приложение через Wayland командой `GDK_BACKEND=wayland flutter run -d linux --release`.

### Windows (PowerShell)

```powershell
if (!(Test-Path .env)) { Copy-Item .env.example .env }
flutter pub get
dart run build_runner build
flutter run -d windows
```

Для сборки без запуска используйте `flutter build linux` или `flutter build windows` на соответствующей платформе.

## Переменные окружения (`.env`)

| Переменная | Описание |
|------------|----------|
| `DB_PATH` | Файл SQLite в папке проекта (по умолчанию `.data/commissariat.db`) |
| `CLEAR_DATABASE_ON_START` | `true` — удалить БД при старте |
| `SEED_DATABASE` | `true` — загрузить демо-данные, если БД пуста |

Папки `.data/` и `artifacts/screenshots/` в `.gitignore`.

## Тесты

```bash
flutter analyze
flutter test
flutter test integration_test -d linux  # в Windows замените linux на windows
```

Скриншоты сценариев сохраняются в `artifacts/screenshots/<папка_сценария>/`.

## Архитектура

- `lib/domain` — сущности и перечисления по методичке
- `lib/application` — `DataStore`, `MedicalBoard`, `AssignmentService`, `CommissariatRegistry`
- `lib/data` — Drift/SQLite, seed, bootstrap
- `lib/ui` — `MainWindow`, панели и диалоги (только через фасад)
