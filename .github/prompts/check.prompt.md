---
description: Read-only verification of the generated project, build, tests, CI workflow, ignored output, and Git status.
agent: build-engineer
---

# check

## Preconditions

- All generation stages have completed.
- Run from the repository root with the project's configured CMake/compiler available.

## Actions

This command is read-only: do not edit, delete, stage, or commit files. Verify:

1. Required directories and files exist: `src/`, `tests/`, `docs/`, `src/main.cpp`, `src/calc.hpp`, `src/calc.cpp`, `tests/test_calc.cpp`, `CMakeLists.txt`, `README.md`, `.gitignore`, `.gitattributes`, `ci.sh`, `ci.bat`, and `.github/workflows/ci.yml`.
2. `CMakeLists.txt` requires at least CMake 3.20, uses C++17, defines `calc`, `hello`, and `calc_tests`, pins GoogleTest to release tag `v1.15.2`, enables tests, sets `gtest_force_shared_crt ON` for MSVC, and calls `gtest_discover_tests`.
3. Run the platform-appropriate CI script. It must configure/build Release, pass CTest, and check exact program output `Hello World`.
4. The workflow has exactly one job and exactly `ubuntu-latest`, `windows-latest`, `macos-latest` under `matrix.os`; both `push` and `pull_request` target only `develop` and `master`; YAML delegates build steps to scripts.
5. `git check-ignore build/` succeeds and `git ls-files build/` reports no tracked build output.
6. Check tracked and changed files for accidentally committed secrets without displaying secret values. If suspicious credentials are found, report only the path and type of suspected secret.
7. Display `git status --short --branch`; do not change the working tree.

## Expected files

No files are created or changed by `check`. It returns a concise pass/fail report for each verification area.

## Verification commands

```text
git check-ignore build/
git ls-files build/
git status --short --branch
```

Additionally run `ci.bat` on Windows or `bash ci.sh` on Linux/macOS and inspect the workflow and project structure.

## Error message

On failure, stop and report: `check failed: <check number/name> — <exact command and diagnostic>.` Do not mask failures or claim the project is valid. For suspected secrets, do not print their contents; identify only the file path and suspected credential type.
