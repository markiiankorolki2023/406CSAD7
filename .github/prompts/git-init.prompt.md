---
description: Verify the current Git repository, add missing project ignore rules, and report Git status.
agent: build-engineer
---

# git-init

## Preconditions

- Run from the repository root.
- The directory must already be a Git worktree. Do not create a nested repository or initialize Git automatically.
- Inspect `.gitignore` and the current working tree before changing anything.

## Actions

1. Verify `git rev-parse --show-toplevel` succeeds and identifies the current project root.
2. Create `.gitignore` if missing, otherwise preserve it and append only absent entries from the project's required ignore list: `build/`, `out/`, `cmake-build-*/`, `.vs/`, `.vscode/`, `.idea/`, `*.obj`, `*.o`, `*.exe`, `*.log`, and `CMakeUserPresets.json`.
3. Never delete or overwrite existing content. Do not stage or commit.
4. Display `git status --short --branch`.

## Expected files

- `.gitignore` with each required rule present once; no other file should be changed by this command.

## Verification commands

```text
git rev-parse --show-toplevel
git check-ignore -v build/
git status --short --branch
```

Check that every ignore entry occurs once and that only `.gitignore` is newly changed by this command.

## Error message

On failure, stop and report: `git-init failed: <stage> — <exact reason>.` If this is not a Git worktree, say `git-init failed: repository check — run this command from the existing repository root; no files were changed.` Do not proceed to later stages.
