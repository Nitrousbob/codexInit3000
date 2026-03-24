# Codex Workspace Bootstrap

This folder holds a reusable bootstrap for setting up new project folders for Codex.

It is designed so you can:
- keep the bootstrap in its own repo if you want
- fetch the script or template files with `wget`
- generate workspace-local `STARTUP.md`, `AGENTS.md`, `CODEX.md`, and `session-summary.md`
- use it even when the target project folder is not a git repo
- publish it as a small standalone utility repo

## Main Script

Run:

```bash
./init-codex-workspace.sh /path/to/project
```

The script will ask a few setup questions and generate starter files.

Use `--force` to overwrite existing bootstrap files:

```bash
./init-codex-workspace.sh --force /path/to/project
```

## Standalone Repo Use

This folder is structured so it can be moved into its own repo directly.

See:
- [`AGENTS.md`](/home/bearf/a-CSharpPG/codex-workspace-bootstrap/AGENTS.md)
- [`VERSION`](/home/bearf/a-CSharpPG/codex-workspace-bootstrap/VERSION)
- [`PUBLISHING.md`](/home/bearf/a-CSharpPG/codex-workspace-bootstrap/PUBLISHING.md)

## Suggested Hosting Pattern

If you want this portable across machines, put this folder in its own git repo.

Then you can:
- clone the repo once and run the script locally
- or use `wget` to pull just the script into a new folder
- or fetch individual template files from the repo when needed

The target project folder does not need to be a git repo just to use these files.

## `wget` Pattern

If this folder lives in a GitHub repo, the standard raw-file pattern is:

```bash
wget -O init-codex-workspace.sh https://raw.githubusercontent.com/<owner>/<repo>/main/init-codex-workspace.sh && chmod +x init-codex-workspace.sh
```

Then run:

```bash
./init-codex-workspace.sh .
```
