# Використання агента

## Вимоги

Потрібні GitHub Copilot CLI, CMake 3.20 або новіший, Visual Studio 2022 зі встановленими компонентами розробки C++, а також доступ до мережі для першого завантаження GoogleTest через CMake `FetchContent`. Агент не встановлює програми чи компілятори.

## Запуск у Copilot CLI на Windows

Відкрийте PowerShell або Git Bash у корені репозиторію `406CSAD7`. Запустіть CLI з агентом:

```powershell
copilot --agent build-engineer
```

У запиті Copilot попросіть виконати повну ініціалізацію, наприклад: `Виконай повний init-процес для проєкту hello, дотримуйся init.prompt.md і зупиняйся на першій помилці.` Щоб виконати окремий етап, попросіть відповідно `git-init`, `create-project`, `create-build`, `create-actions` або `check`.

Файли команд у `.github/prompts/` описують ці етапи. За документацією Copilot CLI цієї версії, CLI не завантажує `.github/prompts/*.prompt.md` як slash-команди. Тому передайте запит агенту як наведений вище текст або скопіюйте потрібні інструкції з prompt-файлу; не вводьте `/init` чи іншу slash-команду, очікуючи, що CLI її автоматично знайде.

## Локальна перевірка: PowerShell і Visual Studio 2022

У корені проєкту запустіть:

```powershell
cmake -S . -B build -G "Visual Studio 17 2022" -A x64 -D CMAKE_BUILD_TYPE=Release
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
.\build\Release\hello.exe
```

У командах конфігурації використовуйте пробіл між `-D` і `CMAKE_BUILD_TYPE=Release`: цей запис рівнозначний злитому варіанту й не відхиляється фільтром політики командного середовища.

Остання команда має надрукувати рівно `Hello World`. Для повного набору перевірок скриптом виконайте:

```powershell
.\ci.bat
```

Якщо скрипт не запускається без префікса, виконайте `cmd /c ci.bat`. Використовуйте Visual Studio 2022 із C++ workload; агент не перемикає генератор на інший і не встановлює відсутні компоненти.

## Локальна перевірка: Git Bash

Git Bash також може запускати CMake із Visual Studio 2022, якщо його генератор доступний у середовищі:

```bash
cmake -S . -B build -G "Visual Studio 17 2022" -A x64 -D CMAKE_BUILD_TYPE=Release
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
./build/Release/hello.exe
```

Щоб перевірити shell-скрипт, використовуйте `bash ci.sh` у Linux/macOS або сумісному Unix-середовищі. На Windows із Visual Studio рекомендований `ci.bat`, оскільки проєкт використовує multi-config генератор.

## Очікувані результати

- Збірка Release зберігається в `build/`.
- У Windows з Visual Studio виконуваний файл: `build/Release/hello.exe`.
- У Linux і macOS: `build/hello`.
- CTest знаходить тест `Calc.BasicAddition` і завершується з кодом 0.
- Виконуваний файл друкує `Hello World`.
- Локальна папка `build/` ігнорується Git.

## Запуск через GitHub Copilot CLI

Виконуйте команди з PowerShell у корені репозиторію. Команда оркестратора запускає повний `init`:

```powershell
copilot --agent build-engineer -p 'Виконай init з .github/prompts/init.prompt.md для проєкту hello, простір імен ki406' --allow-tool write --allow-tool 'shell(cmake:*)' --allow-tool 'shell(ctest:*)' --allow-tool 'shell(bash:*)' --allow-tool 'shell(cmd.exe:*)' --allow-tool 'shell(git status)' --allow-tool 'shell(git grep)' --deny-tool 'shell(git push)' --deny-tool 'shell(git commit)' --deny-tool 'shell(rm)' --deny-tool 'shell(Remove-Item)'
```

Для окремої перевірки скористайтеся командою:

```powershell
copilot --agent build-engineer -p 'Виконай check з .github/prompts/check.prompt.md' --allow-tool write --allow-tool 'shell(cmake:*)' --allow-tool 'shell(ctest:*)' --allow-tool 'shell(bash:*)' --allow-tool 'shell(cmd.exe:*)' --allow-tool 'shell(git status)' --allow-tool 'shell(git grep)' --deny-tool 'shell(git push)' --deny-tool 'shell(git commit)' --deny-tool 'shell(rm)' --deny-tool 'shell(Remove-Item)'
```

Прапорці `--allow-tool` надають агенту потрібний доступ до запису й перевірочних команд; `--deny-tool` явно забороняють пушення, коміти та видалення файлів. Заборона має пріоритет над дозволом. У неінтерактивному режимі складені команди (цикли, конвеєри й ланцюжки) та запис `-DCMAKE_BUILD_TYPE=Release` відхиляються, тому агент запускає прості окремі команди й використовує рівнозначний запис `-D CMAKE_BUILD_TYPE=Release`.
