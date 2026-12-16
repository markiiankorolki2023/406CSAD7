---
description: Orchestrate the complete project initialization from Git checks through scaffold, build, Actions, and final verification.
agent: build-engineer
---

# init

## Preconditions

- The user requests full initialization of the `hello` project in the existing repository.
- Start at the repository root and inspect current files first.
- Never delete or silently overwrite existing content. If an incompatible conflict prevents safe progress, stop at that stage.

## Actions and data flow

Run the following command prompts in order, applying each prompt's full instructions:

1. `git-init`: verify existing Git root; ensure `.gitignore` rules exist; report status.
2. `create-project`: pass project name `hello` and namespace `ki406`; create source scaffold, README, docs directory, and text/ignore rules.
3. `create-build`: use the source declarations from step 2; create CMake, GoogleTest/CTest test, and CI scripts; build and test.
4. `create-actions`: use scripts from step 3; create the workflow and artifact upload.
5. `check`: verify all outputs, build/test, matrix, ignored build output, secret hygiene, and Git status without changing files.

Pass only the needed outputs and verified status between stages. Do not repeat earlier successful work. If the active client cannot invoke prompt files directly, follow their instructions as sequential stages rather than claiming slash-command execution.

## Expected files

All project scaffold, build/test, and Actions files specified in the three skills and the `hello` structure, including `.github/workflows/ci.yml`. The `check` stage creates no files.

## Verification commands

Use the platform-appropriate CI command from `create-build` (`ci.bat` on Windows or `bash ci.sh` on Linux/macOS), then perform all read-only checks from `check.prompt.md`.

## Error handling and final report

At the first failed command, conflicting file, or failed verification, stop immediately. Report `init stopped at <stage>: <exact reason>.` Do not attempt later stages or report success. On completion, summarize created/updated files, build and test results, workflow matrix, and any pre-existing files left unchanged.

## Error message

`init failed at <stage> — <exact command, path, or diagnostic>. No later stages were run.`
