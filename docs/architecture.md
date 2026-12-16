# Архітектура Build Engineer

## Призначення

Агент автоматизує підготовку невеликого C++17-проєкту від перевірки наявного Git-репозиторію до збірки, тестів через CTest і CI для Linux, Windows та macOS. Цільовий проєкт `hello` друкує `Hello World`; бібліотека надає `ki406::add(int a, int b)`, а тест `Calc.BasicAddition` перевіряє додавання.

Агент створює тільки інфраструктуру, потрібну запитаному етапу. Команда `init` є майбутнім оркестрованим запуском генерації; створення цього агента саме по собі не створює CMake, код програми, тести або CI-файли проєкту.

## Skills

| Skill | Відповідальність | Основний результат |
|---|---|---|
| `project-scaffold` | Структура, вихідні файли, README, Git-правила | `src/`, `tests/`, `docs/`, джерела та метадані репозиторію |
| `build-and-test` | CMake, GoogleTest, CTest та локальні скрипти | `CMakeLists.txt`, `test_calc.cpp`, `ci.sh`, `ci.bat` |
| `github-actions` | Матриця платформ і артефакт програми | `.github/workflows/ci.yml` |

GoogleTest підключається через CMake `FetchContent` з фіксованим релізним тегом `v1.15.2`. Це не встановлює інструмент у систему; для першої конфігурації потрібен доступ до джерела залежності.

## Commands та потік даних

`git-init` перевіряє Git root та додає лише відсутні ignore-правила. `create-project` передає ім'я `hello` і простір імен `ki406` до scaffold skill. `create-build` спирається на створені ним заголовок і реалізацію, після чого додає CMake, тест і скрипти. `create-actions` посилається на скрипти, а не відтворює команди збірки у YAML. `check` читає кінцевий стан та виконує перевірки без змін.

Оркестратор `init` послідовно виконує `git-init` → `create-project` → `create-build` → `create-actions` → `check`. Кожен етап передає наступному тільки необхідні шляхи, параметри та результат перевірки. На першій помилці оркестратор зупиняється, називає етап і точну причину, не запускає наступні кроки й не формує звіт про успіх.

## Відповідність файлів ролям

| Файл або група | Роль |
|---|---|
| `.github/agents/build-engineer.agent.md` | Роль агента, межі, безпека, правила повторного запуску та завершення |
| `.github/skills/project-scaffold/SKILL.md` | Вимоги до каталогів, джерел, README, `.gitignore`, `.gitattributes` |
| `.github/skills/build-and-test/SKILL.md` | Вимоги до CMake, GoogleTest, CTest і локальних скриптів |
| `.github/skills/github-actions/SKILL.md` | Вимоги до матриці GitHub Actions та завантаження артефакту |
| `.github/prompts/git-init.prompt.md` | Перевірка репозиторію та ignore-правил |
| `.github/prompts/create-project.prompt.md` | Запуск scaffold етапу |
| `.github/prompts/create-build.prompt.md` | Запуск build/test етапу |
| `.github/prompts/create-actions.prompt.md` | Запуск workflow етапу |
| `.github/prompts/check.prompt.md` | Read-only перевірка готового результату |
| `.github/prompts/init.prompt.md` | Послідовний оркестратор із зупинкою на помилці |
| `docs/architecture.md` | Цей опис компонентів і взаємодії |
| `docs/usage.md` | Запуск агента та локальні команди перевірки |
| `docs/ai-log.md` | Журнал запиту, створених файлів і рішень |
| `README.md` | Короткий опис навчального проєкту та використання агента |

Промпти в `.github/prompts/` збережені у запитаному форматі. Поточна документація Copilot CLI зазначає, що CLI не читає VS Code prompt-файли `.github/prompts/*.prompt.md` як slash-команди; їхній текст треба передати вручну або використати клієнт, який підтримує ці prompt-файли.
