# Publishing And Fetching

This bootstrap folder can live inside a larger workspace, or it can be moved into its own git repo.

The main use case for a standalone repo is simple distribution:
- clone once and run locally
- or fetch the installer script with `wget`
- or fetch specific files as needed

The target project folder does not need to be a git repo.

## Suggested Repo Shape

If you publish this as its own repo, keep the root like this:

```text
codex-workspace-bootstrap/
  AGENTS.md
  README.md
  VERSION
  PUBLISHING.md
  init-codex-workspace.sh
```

## One-Line Download Pattern

Replace `<owner>` and `<repo>` with your GitHub values:

```bash
wget -O init-codex-workspace.sh https://raw.githubusercontent.com/<owner>/<repo>/main/init-codex-workspace.sh && chmod +x init-codex-workspace.sh
```

Then run it:

```bash
./init-codex-workspace.sh .
```

If you want to generate files into some other folder:

```bash
./init-codex-workspace.sh /path/to/project
```

## One-Line Install And Run

This version downloads the script, marks it executable, runs it for the current folder, and then deletes the installer:

```bash
wget -O /tmp/init-codex-workspace.sh https://raw.githubusercontent.com/<owner>/<repo>/main/init-codex-workspace.sh && chmod +x /tmp/init-codex-workspace.sh && /tmp/init-codex-workspace.sh . && rm /tmp/init-codex-workspace.sh
```

Use that only if you are comfortable running a remote script after inspecting the source.

## Pulling Files Without Git

You do not need `git clone` or `git init` just to use the bootstrap.

Options:
- fetch the script with `wget`
- copy the folder manually
- clone the bootstrap repo somewhere once, then run the script against any local folder

The generated target folder can stay as a plain directory with no repo at all.
