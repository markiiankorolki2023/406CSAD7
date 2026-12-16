---
name: github-actions
description: Create a cross-platform GitHub Actions CI workflow that calls the repository's existing platform build-and-test scripts.
---

# GitHub Actions

Use this skill after `ci.sh` and `ci.bat` exist. Create `.github/workflows/ci.yml` with one job and a matrix whose sole `os` dimension contains exactly `ubuntu-latest`, `windows-latest`, and `macos-latest`.

## Workflow requirements

- Trigger on `push` and `pull_request`, each restricted to branches `develop` and `master`.
- Use one job with `runs-on: ${{ matrix.os }}` and the three-entry OS matrix.
- Steps: checkout, call `bash ci.sh` on Ubuntu/macOS or `ci.bat` on Windows, then upload the executable as an artifact.
- Before generating or updating the workflow, verify the major versions of official actions against their current official releases; do not rely on stale examples or remembered versions. Use `actions/checkout@v7` and `actions/upload-artifact@v7` (Node.js 24).
- Delegate all configure/build/test/output validation to the scripts. Do not duplicate CMake, build, CTest, or program-run commands in YAML.
- Upload `build/Release/hello.exe` on Windows and `build/hello` on Ubuntu/macOS. Use `actions/upload-artifact@v7`, give artifacts an OS-specific name, and fail if the expected artifact path is absent.
- Do not add tokens, secrets, unrelated jobs, or additional matrix values.
- Preserve existing workflow configuration and avoid adding duplicate steps/triggers on rerun.

## Example

Input: `ci.sh` and `ci.bat` already perform the complete Release build and checks.

Expected result: `.github/workflows/ci.yml` runs the platform script on each of the three OS matrix values for pushes and pull requests targeting `develop` or `master`, and uploads that platform's executable.

## Verification

- Inspect the workflow to confirm exactly one job and exactly the required three `matrix.os` entries.
- Confirm both triggers include only `develop` and `master`.
- Confirm the OS-specific script selection and artifact paths.
- Confirm YAML contains no repeated configure/build/test commands.
- If available, validate YAML syntax with an already-installed validator; do not install one.

## Common failure

The platform script or executable path may be missing, or a YAML validator may report invalid syntax. First run the relevant script locally and use the exact platform-specific path. Fix only the malformed workflow section; do not work around a blocked command with another interpreter or install a validator without the user's request.
