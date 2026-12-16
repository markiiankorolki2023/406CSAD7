---
description: Create the three-platform GitHub Actions CI workflow using the project scripts.
agent: build-engineer
---

# create-actions

## Preconditions

- `create-build` has succeeded and both `ci.sh` and `ci.bat` exist.
- Inspect `.github/workflows/ci.yml` if it already exists; preserve compatible configuration and never overwrite unrelated jobs.

## Actions

Apply `.github/skills/github-actions/SKILL.md`. Create or minimally update `.github/workflows/ci.yml` for `push` and `pull_request` to `develop` and `master`, with one job and matrix `os: [ubuntu-latest, windows-latest, macos-latest]`. Run `bash ci.sh` on Ubuntu/macOS and `ci.bat` on Windows; upload the matching executable. YAML must call scripts rather than repeat build commands.

## Expected files

`.github/workflows/ci.yml`, containing one job, the exact three matrix entries, both branch-filtered triggers, the appropriate script calls, and an OS-named executable artifact.

## Verification commands

```text
git status --short
```

Inspect the workflow structure and exact matrix values; use an already-installed YAML validator if available. Do not install a validator.

## Error message

On failure, stop and report: `create-actions failed: <workflow stage> — <exact path or diagnostic>.` If an existing workflow cannot be safely reconciled, identify the conflicting section and leave it intact.
