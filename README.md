# 406CSAD7 — hello

**Студент:** Король Маркіян Олегович  
**Група:** КІ-406  
**Номер у списку:** 7  
**Варіант:** 1 (7 за модулем 6)

Навчальний проєкт на C++17: програма `hello` виводить `Hello World`, а бібліотека `ki406` надає функцію додавання `ki406::add`. Тест `Calc.BasicAddition` запускається через CTest із GoogleTest, який CMake завантажує через FetchContent із зафіксованого релізу.

## Збірка й перевірка

Потрібні CMake 3.20+ і сумісний компілятор C++17. Під час першого конфігурування потрібен доступ до мережі для завантаження GoogleTest.

Виконайте команди окремо з кореня репозиторію:

```powershell
cmake -S . -B build -D CMAKE_BUILD_TYPE=Release
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
.\build\Release\hello.exe
```

Для повної перевірки на Windows запустіть `cmd.exe /c .\ci.bat`; на Linux/macOS — `bash ci.sh`. Програма має вивести рівно `Hello World`. Артефакти збірки зберігаються в `build/`, який ігнорується Git.

## Інфраструктура агента

Build Engineer, його skills і prompts розташовані в `.github/`. Документація використання й архітектури агента є в [`docs/`](docs/).

Інструкції запуску агента через GitHub Copilot CLI наведені в [документації використання](docs/usage.md#запуск-через-github-copilot-cli).
