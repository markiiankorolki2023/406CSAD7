---
name: project-scaffold
description: Create or safely complete a small C++17 project skeleton with source files, documentation, README, and Git text/ignore rules from a project name and namespace.
---

# Project scaffold

Use this skill when the user supplies a project name and C++ namespace and asks for the source/documentation skeleton. For this repository, use project name `hello` and namespace `ki406`.

## Inputs

- Required: project name and C++ namespace.
- Defaults for this assignment: `hello`, `ki406`.
- Keep identifiers and paths in English. Write human-facing documentation in Ukrainian.

## Expected structure

Create missing directories and files without replacing unrelated or customized content:

```text
src/
  main.cpp
  calc.hpp
  calc.cpp
tests/
  test_calc.cpp
docs/
CMakeLists.txt
README.md
.gitignore
.gitattributes
```

The later build stage owns `CMakeLists.txt` and `tests/test_calc.cpp`; do not create or edit those as part of this skill unless the user explicitly asks to combine stages. For the requested `hello` scaffold:

- `src/main.cpp` prints exactly `Hello World` followed by a newline and returns success.
- `src/calc.hpp` declares `int add(int a, int b)` in namespace `ki406`.
- `src/calc.cpp` defines the same function and returns the sum.
- `README.md` documents the student (Король Маркіян Олегович, КІ-406, №7, варіант 1), purpose, and later build/test usage; do not claim a build exists until it has been run.
- `docs/` is present for project documentation.
- `.gitattributes` contains these rules once each:

  ```gitattributes
  * text=auto
  *.sh text eol=lf
  *.bat text eol=crlf
  ```

- `.gitignore` contains these patterns once each:

  ```gitignore
  build/
  out/
  cmake-build-*/
  .vs/
  .vscode/
  .idea/
  *.obj
  *.o
  *.exe
  *.log
  CMakeUserPresets.json
  ```

Append only missing ignore/attribute rules. Preserve existing line endings and unrelated rules.

## Example

Input: project name `hello`, namespace `ki406`.

Expected result: the directories and scaffold files above exist; `main.cpp` prints `Hello World`; the `ki406::add` declaration and definition are consistent; README is in Ukrainian; ignore and attribute rules are present without duplicates.

## Verification

- Confirm all required scaffold paths exist.
- Confirm `.gitignore` contains `build/` (and each requested ignore entry appears at most once).
- Confirm `.gitattributes` contains the three specified rules.
- Inspect source declaration/definition and exact output string.
- Run `git status --short` and ensure only in-scope files are changed.

## Common failure

An existing file contains incompatible user changes or a required path is a non-directory. Do not replace it; report the exact path and conflict and ask the user to resolve it or authorize a specific edit. If Git ignores are missing, append only the missing lines and rerun the uniqueness check.
