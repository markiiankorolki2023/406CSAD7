---
name: build-and-test
description: Add and run a CMake 3.20+ C++17 Release build, GoogleTest/CTest tests, and cross-platform scripts for the hello project.
---

# Build and test

Use this skill after the source scaffold exists. Keep all generated build files in `build/`, which must be ignored by Git.

## Build specification

Create or minimally reconcile root `CMakeLists.txt`:

- Require CMake 3.20 or newer and set C++17 as required, with compiler extensions disabled.
- Define library target `calc` from `src/calc.cpp` and expose `src/` as its public include directory.
- Define executable target `hello` from `src/main.cpp`, linked to `calc`.
- Use `FetchContent` for GoogleTest pinned to the release tag `v1.15.2`; do not track a moving branch or tag.
- Set `gtest_force_shared_crt ON` when using MSVC before making GoogleTest available.
- Enable testing, define `calc_tests` from `tests/test_calc.cpp`, link it with `calc` and `GTest::gtest_main`, include `GoogleTest`, and register discovered tests using `gtest_discover_tests(calc_tests)`.

Create `tests/test_calc.cpp` with `TEST(Calc, BasicAddition)` checking `ki406::add(2, 3) == 5`.

Create executable `ci.sh` and Windows `ci.bat`. Both scripts must stop on any failed command, use a nonzero exit code for failures, and perform these steps in order:

1. `cmake -S . -B build -D CMAKE_BUILD_TYPE=Release`
2. `cmake --build build --config Release`
3. `ctest --test-dir build -C Release --output-on-failure`
4. Run `hello` and fail unless its output is exactly `Hello World`.

Use `build/hello` on Linux/macOS. For Visual Studio's multi-configuration generator, use `build/Release/hello.exe` on Windows. The batch script may also support `build/hello.exe` if that is the actual generated path.

## Example

Input: existing scaffold for `hello`, namespace `ki406`; MSVC and CMake are available.

Expected result: root `CMakeLists.txt`, `tests/test_calc.cpp`, `ci.sh`, and `ci.bat` are present; `calc`, `hello`, and `calc_tests` are the intended CMake targets; GoogleTest is pinned to `v1.15.2`; a Release build, discovered CTest test, and exact program-output check all succeed.

## Verification

Run the platform-appropriate script from the repository root (`bash ci.sh` on Linux/macOS or `ci.bat` on Windows). Also confirm:

- CMake configuration and compilation return success.
- `ctest --test-dir build -C Release --output-on-failure` passes.
- The executable prints exactly `Hello World`.
- Windows uses the Visual Studio generator and Release executable path; Linux/macOS use `build/hello`.

When running CMake configuration directly, keep a space between `-D` and `CMAKE_BUILD_TYPE=Release`. This spelling is equivalent to the joined form and avoids rejection by the command environment's policy filter.

## Common failure

Configuration may fail because the pinned GoogleTest source cannot be fetched (for example, network access is unavailable), or compilation may fail because CMake/compiler tools are absent or below the required version. Report the failing command and diagnostic; do not install software or silently change the pinned tag. Ask the user to provide network access or install/configure the required tools, then rerun the same script.
