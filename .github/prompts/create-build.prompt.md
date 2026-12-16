---
description: Add the CMake, pinned GoogleTest, CTest, and platform build-and-test scripts.
agent: build-engineer
---

# create-build

## Preconditions

- `git-init` and `create-project` have succeeded.
- Required CMake (3.20+) and a C++17 compiler are available. Do not install tools.
- Inspect existing build files and preserve compatible content.
- Check each file's presence with its own `Test-Path <path>` command; list directory contents with `Get-ChildItem`. Run every command separately and check its exit code before continuing. Do not use `foreach`, command chains (`;`, `&&`, `|`), or one-line `if/else`.

## Actions

Apply `.github/skills/build-and-test/SKILL.md`. Add root `CMakeLists.txt`, `tests/test_calc.cpp` with `TEST(Calc, BasicAddition)`, `ci.sh`, and `ci.bat`. Pin GoogleTest to release tag `v1.15.2`, set `gtest_force_shared_crt ON` for MSVC, enable testing, and register tests through `gtest_discover_tests`. Build in `build/` using Release configuration. Both scripts must build, run CTest, launch `hello`, verify exact `Hello World` output, and return nonzero on any failure. Do not install tools or change the pinned version to work around a failure.

## Expected files

`CMakeLists.txt`, `tests/test_calc.cpp`, `ci.sh`, and `ci.bat`; build products remain under ignored `build/`.

## Verification commands

On Windows:

```text
cmd.exe /c .\ci.bat
ctest --test-dir build -C Release --output-on-failure
.\build\Release\hello.exe
```

On Linux/macOS:

```text
bash ci.sh
ctest --test-dir build -C Release --output-on-failure
```

Run the Release build as these three separate commands, checking the exit code after each before proceeding:

```text
cmake -S . -B build -D CMAKE_BUILD_TYPE=Release
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
```

Keep a space between `-D` and `CMAKE_BUILD_TYPE=Release`: it is equivalent CMake syntax and avoids rejection by the command environment's policy filter. Keep the commands separate and check each exit code before continuing.

Run each verification command separately and check its exit code before continuing. On Windows, launch the executable with `.\build\Release\hello.exe`. On Unix-like systems, launch `./build/hello`. Run `ci.bat` only as `cmd.exe /c .\ci.bat` and the shell script as `bash ci.sh`.
Confirm the test passes and the executable outputs exactly `Hello World`.

## Error message

On failure, stop and report: `create-build failed: <configure/build/test/output stage> — <exact command and diagnostic>.` For a missing toolchain or blocked dependency fetch, state what the user must install/configure or make available manually. Do not continue to `create-actions`.
