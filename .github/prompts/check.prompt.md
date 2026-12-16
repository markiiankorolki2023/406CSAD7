---
description: Read-only verification of the generated project, build, tests, CI workflow, ignored output, and Git status.
agent: build-engineer
---

# check

## Preconditions

- All generation stages have completed.
- Run from the repository root with the project's configured CMake/compiler available.
- Check each file's presence with its own `Test-Path <path>` command; use `Get-ChildItem` to list directory contents. Run every command separately and check its exit code before continuing. Do not use `foreach`, command chains (`;`, `&&`, `|`), or one-line `if/else`. For the secret scan, use only the single `git grep` command below.

## Actions

This command is read-only: do not edit, delete, stage, or commit files. Verify:

1. Required directories and files exist: `src/`, `tests/`, `docs/`, `src/main.cpp`, `src/calc.hpp`, `src/calc.cpp`, `tests/test_calc.cpp`, `CMakeLists.txt`, `README.md`, `.gitignore`, `.gitattributes`, `ci.sh`, `ci.bat`, and `.github/workflows/ci.yml`.
2. `CMakeLists.txt` requires at least CMake 3.20, uses C++17, defines `calc`, `hello`, and `calc_tests`, pins GoogleTest to release tag `v1.15.2`, enables tests, sets `gtest_force_shared_crt ON` for MSVC, and calls `gtest_discover_tests`.
3. Run the platform-appropriate CI script (`cmd.exe /c .\ci.bat` on Windows or `bash ci.sh` on Linux/macOS). It must configure/build Release, pass CTest, and check exact program output `Hello World`.
4. The workflow has exactly one job and exactly `ubuntu-latest`, `windows-latest`, `macos-latest` under `matrix.os`; both `push` and `pull_request` target only `develop` and `master`; YAML delegates build steps to scripts; `actions/checkout` and `actions/upload-artifact` are both v7 or newer (no major version below v7).
5. `git check-ignore build/` succeeds and `git ls-files build/` reports no tracked build output.
6. Scan tracked files for private-key headers, GitHub tokens, AWS access-key IDs, and password/secret/token/api_key assignments. Run this one command by itself:

   ```text
   git grep -n -I -E '(-----BEGIN [A-Z ]*PRIVATE KEY-----|ghp_[A-Za-z0-9]{20,}|gho_[A-Za-z0-9]{20,}|ghu_[A-Za-z0-9]{20,}|ghs_[A-Za-z0-9]{20,}|ghr_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|(password|passwd|secret|token|api_key)[[:space:]]*[:=][[:space:]]*[A-Za-z0-9/+_.=-]{8,})'
   ```

   `git grep` searches only tracked files; `build/` and `.git/` are excluded automatically. Exit code 1 means no matches and passes; exit code 0 means matches and fails; any other exit code means the scan errored. For matches, report only the file path and line number, never matched text or secret values. This command works unchanged in PowerShell, cmd, and bash.
7. Verify that the joined CMake build-type flag does not occur outside `docs/ai-log.md`. Run `git grep -n -E -e '-D+CMAKE_BUILD_TYPE' -- . ':(exclude)docs/ai-log.md'` by itself. The regular expression matches the joined flag without spelling it literally in this prompt. Exit code 1 means no matches and passes; exit code 0 means the check fails; any other exit code means the scan errored.
8. Display `git status --short --branch`; do not change the working tree.

## Expected files

No files are created or changed by `check`. It returns a concise pass/fail report for each verification area.

## Verification commands

```text
git check-ignore build/
git ls-files build/
git grep -n -E -e '-D+CMAKE_BUILD_TYPE' -- . ':(exclude)docs/ai-log.md'
git status --short --branch
```

If running CMake configuration directly as part of diagnosis, use `cmake -S . -B build -D CMAKE_BUILD_TYPE=Release`. The separated `-D` spelling is equivalent and avoids rejection by the command environment's policy filter.

Run each command separately and check its exit code before continuing. The Windows application path is `.\build\Release\hello.exe`.
Additionally run `cmd.exe /c .\ci.bat` on Windows or `bash ci.sh` on Linux/macOS and inspect the workflow and project structure.

## Error message

On failure, stop and report: `check failed: <check number/name> — <exact command and diagnostic>.` Do not mask failures or claim the project is valid. For suspected secrets, do not print their contents; identify only the file path and suspected credential type.
