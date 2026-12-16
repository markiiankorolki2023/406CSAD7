---
description: Add the CMake, pinned GoogleTest, CTest, and platform build-and-test scripts.
agent: build-engineer
---

# create-build

## Preconditions

- `git-init` and `create-project` have succeeded.
- Required CMake (3.20+) and a C++17 compiler are available. Do not install tools.
- Inspect existing build files and preserve compatible content.

## Actions

Apply `.github/skills/build-and-test/SKILL.md`. Add root `CMakeLists.txt`, `tests/test_calc.cpp` with `TEST(Calc, BasicAddition)`, `ci.sh`, and `ci.bat`. Pin GoogleTest to release tag `v1.15.2`, set `gtest_force_shared_crt ON` for MSVC, enable testing, and register tests through `gtest_discover_tests`. Build in `build/` using Release configuration. Both scripts must build, run CTest, launch `hello`, verify exact `Hello World` output, and return nonzero on any failure. Do not install tools or change the pinned version to work around a failure.

## Expected files

`CMakeLists.txt`, `tests/test_calc.cpp`, `ci.sh`, and `ci.bat`; build products remain under ignored `build/`.

## Verification commands

On Windows:

```text
ci.bat
ctest --test-dir build -C Release --output-on-failure
```

On Linux/macOS:

```text
bash ci.sh
ctest --test-dir build -C Release --output-on-failure
```

Confirm the test passes and the executable outputs exactly `Hello World`.

## Error message

On failure, stop and report: `create-build failed: <configure/build/test/output stage> — <exact command and diagnostic>.` For a missing toolchain or blocked dependency fetch, state what the user must install/configure or make available manually. Do not continue to `create-actions`.
