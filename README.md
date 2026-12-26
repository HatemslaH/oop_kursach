# oop_kursach — «Военкомат» (тема 22, СПбГУАП)

В ветке `qt6/qml-cpp` приложение «Военкомат» доступно в двух версиях. Реализация на Qt находится в `qt/`, исходная версия на Flutter сохранена для сравнения.

## Qt 6 — сборка и запуск

Нужны CMake 3.21+, компилятор C++17 и Qt 6.5+ с Qt Quick, Quick Controls, Qt SQL, драйвером QSQLITE и Qt Test. Для сборки без тестов добавьте `-DBUILD_TESTING=OFF` к команде настройки CMake. Flutter для сборки Qt не требуется.

Из корня проекта в Linux выполните

```bash
cmake -S qt -B build/qt-release -DCMAKE_BUILD_TYPE=Release
cmake --build build/qt-release --parallel
ctest --test-dir build/qt-release --output-on-failure
./build/qt-release/commissariat
```

В Windows для Visual Studio укажите путь к установленному комплекту Qt в `CMAKE_PREFIX_PATH` и добавьте его каталог `bin` в `PATH`. Выполните в PowerShell

```powershell
cmake -S qt -B build/qt-release
cmake --build build/qt-release --config Release
ctest --test-dir build/qt-release -C Release --output-on-failure
.\build\qt-release\Release\commissariat.exe
```

Программа читает `.env` из рабочего каталога. От него же отсчитывается относительный путь к SQLite. Без `.env` пустая база заполняется демоданными. Для старта с пустой базой скопируйте `.env.example` в `.env` перед первым запуском. Обе версии используют одну схему SQLite и общий файл настроек внешнего вида. Закрывайте одну версию перед запуском другой, поскольку Flutter перезаписывает базу из памяти при сохранении.

Интерфейс находится в `qt/qml/`. Код C++ разделён по задачам.

- `qt/Registry.cpp` принимает операции из QML и обновляет данные после успешной транзакции.
- `qt/Records.cpp` проверяет поля, сохраняет и удаляет записи.
- `qt/Service.cpp` регистрирует осмотры, подбирает места и отменяет распределения.
- `qt/Database.cpp` отвечает за SQLite, транзакции и начальную загрузку данных.
- `qt/Settings.cpp` читает `.env` и хранит настройки интерфейса.

Тесты в `qt/tests.cpp` используют временные данные. Для сохранения снимков окон укажите существующий каталог в переменной окружения `SCREENSHOT_DIR` перед запуском CTest.

В `qt/icons.otf` включены используемые значки Google Material Icons из Flutter SDK. Шрифт сокращён до нужных символов. [Лицензия CC BY 4.0](qt/MaterialIcons_LICENSE.txt).

## Flutter

### Подготовка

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

## Тесты Flutter

```bash
flutter analyze
flutter test
flutter test integration_test -d linux  # в Windows замените linux на windows
```

Скриншоты сценариев сохраняются в `artifacts/screenshots/<папка_сценария>/`.

## Архитектура Flutter

- `lib/domain` — сущности и перечисления по методичке
- `lib/application` — `DataStore`, `MedicalBoard`, `AssignmentService`, `CommissariatRegistry`
- `lib/data` — Drift/SQLite, seed, bootstrap
- `lib/ui` — `MainWindow`, панели и диалоги (только через фасад)
