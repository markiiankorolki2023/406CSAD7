---
description: Create the C++17 project source, documentation folder, README, and Git metadata rules.
agent: build-engineer
---

# create-project

## Preconditions

- `git-init` has succeeded and the current directory is the repository root.
- Inputs are project name `hello` and namespace `ki406`.
- Inspect existing paths first; preserve existing user data and do not overwrite incompatible files.
- Check each file's presence with its own `Test-Path <path>` command, and use `Get-ChildItem` to inspect directory contents. Run every command separately; no `foreach`, command chains (`;`, `&&`, `|`), or one-line `if/else`. Check each command's exit code separately before proceeding.

## Actions

Apply `.github/skills/project-scaffold/SKILL.md` with `hello` and `ki406`. Create the directory/file structure, exact `Hello World` program, matching `ki406::add` declaration and definition, Ukrainian README, `.gitattributes`, and any missing ignore rules. Do not create CMake, tests, CI scripts, or workflow in this stage.

## Expected files

`src/main.cpp`, `src/calc.hpp`, `src/calc.cpp`, `tests/`, `docs/`, `README.md`, `.gitattributes`, and `.gitignore`. `CMakeLists.txt` and `tests/test_calc.cpp` are reserved for `create-build`.

## Verification commands

```text
git status --short
git check-ignore -v build/
```

Run each command separately and check its exit code before continuing.
Also inspect each expected file, source output/declaration consistency, and ensure the requested `.gitattributes` and `.gitignore` entries are not duplicated.

## Error message

On failure, stop and report: `create-project failed: <stage> — <exact path or diagnostic>.` For an incompatible existing file, identify it and explain that no overwrite was performed. Do not continue to `create-build`.
