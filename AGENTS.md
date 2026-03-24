# Bootstrap Project Guidelines

## Purpose
This folder is a standalone bootstrap project for generating Codex-friendly workspace files in other folders.

## Structure
- `init-codex-workspace.sh` is the main interactive scaffold script.
- `README.md` explains local usage and the intended hosting model.
- `VERSION` tracks the bootstrap bundle version.
- `PUBLISHING.md` explains how to host or fetch the bundle from a git repo.

## Editing Guidelines
- Keep the script self-contained and dependency-light.
- Prefer POSIX-friendly shell patterns where practical, but Bash is acceptable.
- Avoid requiring git in the target folder.
- Keep generated markdown concise and easy to customize manually.

## Verification
- Verify changes by running the script against a temporary folder in `/tmp`.
- Confirm generated files are readable and paths resolve as expected.

## Portability
- Assume this folder may be copied into its own repository later.
- Do not hardcode the parent workspace into bootstrap documentation unless it is clearly called out as an example.
