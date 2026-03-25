# Codex Workspace Bootstrap

Small bootstrap repo for setting up a new project folder for Codex.

Why it helps:
- gives each project a clean startup routine
- keeps workspace rules in a few markdown files
- makes it easy to reuse the same setup in any folder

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
- `AGENTS.md`
- `VERSION`
- `PUBLISHING.md`

## Suggested Hosting Pattern

If you want this portable across machines, put this folder in its own git repo.

Then you can:
- clone the repo once and run the script locally
- or use `wget` to pull just the script into a new folder
- or fetch individual template files from the repo when needed

The target project folder does not need to be a git repo just to use these files.

## `wget` Pattern

Download the script into a new folder:

```bash
wget -O init-codex-workspace.sh https://raw.githubusercontent.com/Nitrousbob/codexInit3000/main/init-codex-workspace.sh && chmod +x init-codex-workspace.sh
```

Then run:

```bash
./init-codex-workspace.sh .
```
