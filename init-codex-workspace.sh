#!/usr/bin/env bash

set -euo pipefail

usage() {
    cat <<'EOF'
Usage:
  init-codex-workspace.sh [--force] <target-folder>

Creates workspace bootstrap files in the target folder:
  - STARTUP.md
  - AGENTS.md
  - CODEX.md
  - session-summary.md

Options:
  --force    Overwrite existing files
EOF
}

prompt() {
    local question="$1"
    local default_value="${2:-}"
    local answer

    if [[ -n "$default_value" ]]; then
        read -r -p "$question [$default_value]: " answer
        printf '%s' "${answer:-$default_value}"
        return
    fi

    read -r -p "$question: " answer
    printf '%s' "$answer"
}

prompt_yes_no() {
    local question="$1"
    local default_value="${2:-y}"
    local answer
    local normalized_default

    normalized_default="$(printf '%s' "$default_value" | tr '[:upper:]' '[:lower:]')"

    while true; do
        if [[ "$normalized_default" == "y" ]]; then
            read -r -p "$question [Y/n]: " answer
            answer="${answer:-y}"
        else
            read -r -p "$question [y/N]: " answer
            answer="${answer:-n}"
        fi

        answer="$(printf '%s' "$answer" | tr '[:upper:]' '[:lower:]')"
        case "$answer" in
            y|yes) printf 'yes'; return ;;
            n|no) printf 'no'; return ;;
        esac
    done
}

force=0

if [[ $# -lt 1 ]]; then
    usage
    exit 1
fi

if [[ "${1:-}" == "--force" ]]; then
    force=1
    shift
fi

if [[ $# -ne 1 ]]; then
    usage
    exit 1
fi

target_dir="$1"
mkdir -p "$target_dir"
target_dir="$(cd "$target_dir" && pwd)"

default_name="$(basename "$target_dir")"
project_name="$(prompt "Workspace name" "$default_name")"
language="$(prompt "Primary language or stack" "C#")"
repo_layout="$(prompt "Repo layout summary" "Single repo in this folder")"
run_verification="$(prompt_yes_no "Allow builds/tests/runs by default without asking?" "n")"
uses_daily_notes="$(prompt_yes_no "Use daily session notes?" "y")"
watched_topics="$(prompt "Daily pulse topics" "OpenAI/Codex releases, GitHub Trending, watched repos")"
build_command="$(prompt "Build command" "Fill this in")"
test_command="$(prompt "Test command" "Fill this in")"
run_command="$(prompt "Run command" "Fill this in")"
style_notes="$(prompt "Short coding style note" "Use the project's existing style and file organization")"
commit_notes="$(prompt "Short commit style note" "Use short, direct imperative commit messages")"

if [[ "$run_verification" == "yes" ]]; then
    verification_line="- Verification commands may be run when useful unless the user says otherwise."
    codex_verification_line="5. Run builds, tests, or the app when they are useful to the task unless the user says otherwise."
else
    verification_line="- Do not run builds, tests, or the app unless the user explicitly asks for verification."
    codex_verification_line="5. Only run builds, tests, or the app when the user asks for verification."
fi

if [[ "$uses_daily_notes" == "yes" ]]; then
    resume_line_1="- When resuming prior work, read:"
    resume_line_2="  - \`$target_dir/session-summary.md\`"
    resume_line_3="  - then the latest relevant daily note"
    session_notes_extra="- Add daily notes such as:"
    session_notes_example="  \`$target_dir/session-note-$(date +%F).md\`"
    codex_daily_line="4. Read the latest relevant daily note."
else
    resume_line_1="- When resuming prior work, read \`$target_dir/session-summary.md\`."
    resume_line_2=""
    resume_line_3=""
    session_notes_extra="- Daily notes are optional for this workspace."
    session_notes_example=""
    codex_daily_line="4. Read any repo-specific continuity notes if they exist."
fi

write_file() {
    local file_path="$1"
    local content="$2"

    if [[ -e "$file_path" && "$force" -ne 1 ]]; then
        printf 'skip  %s\n' "$file_path"
        return
    fi

    printf '%s\n' "$content" > "$file_path"
    printf 'write %s\n' "$file_path"
}

startup_content=$(cat <<EOF
# Session Startup

Read this file at the start of each new session.

## Working Agreement
- After reading this file, read \`$target_dir/CODEX.md\` if it exists.
- Treat \`$target_dir\` as the instruction root.
$verification_line
$resume_line_1
$resume_line_2
$resume_line_3

## Repository Layout
- Instruction root: \`$target_dir\`
- $repo_layout

## Session Notes
- Rolling summary:
  \`$target_dir/session-summary.md\`
$session_notes_extra
$session_notes_example

## Optional Startup Extensions
- Codex-specific operating profile:
  \`$target_dir/CODEX.md\`
EOF
)

agents_content=$(cat <<EOF
# Project Guidelines

## Startup Context
At the start of each session, read [\`$target_dir/STARTUP.md\`]($target_dir/STARTUP.md) before suggesting commands or making assumptions about the repository root, verification steps, or prior context.

## Project Structure & Module Organization
- Workspace name: \`$project_name\`
- Primary language or stack: \`$language\`
- Layout: $repo_layout

## Build, Test, and Development Commands
- Build: \`$build_command\`
- Test: \`$test_command\`
- Run: \`$run_command\`

## Coding Style & Naming Conventions
- $style_notes

## Testing Guidelines
- Use the preferred test framework for $language.
- Keep test names descriptive and tied to the behavior under test.
- Default verification path:
  - Build: \`$build_command\`
  - Test: \`$test_command\`

## Commit & Pull Request Guidelines
- $commit_notes
- Include the commands used for verification when behavior changes or bug fixes are involved.
EOF
)

codex_content=$(cat <<EOF
# Codex Workspace Profile

This file defines how Codex should operate in \`$target_dir\`.

## Purpose
- Treat this folder as a long-running \`$language\` workspace with persistent conventions.
- Prefer practical implementation help over broad theory unless the user asks for depth.

## Session Bootstrap
1. Read \`$target_dir/STARTUP.md\`.
2. Follow \`$target_dir/AGENTS.md\`.
3. If resuming work, read \`$target_dir/session-summary.md\`.
$codex_daily_line
$codex_verification_line

## Operating Style
- Assume the user wants hands-on coding help inside the current folder.
- Keep responses concise and concrete.
- Make reasonable assumptions when the local context is sufficient.
- Surface tradeoffs clearly when there is more than one good path.

## Workspace Conventions
- Keep project-specific behavior inside this folder.
- Favor small, durable files that can be copied into another project folder when the pattern proves useful.

## Optional Daily Pulse Check
- This is opt-in behavior, not mandatory on every session.
- If the user wants a live startup check, browse for:
  - $watched_topics
- Keep the result short:
  - date checked
  - 1 to 3 actionable items
  - links only for items worth following up
EOF
)

summary_content=$(cat <<EOF
# Session Summary

Workspace: \`$project_name\`

## Current State
- Add the current working summary here.

## Active Repos
- $repo_layout

## Notes
- Primary language or stack: \`$language\`
- Build command: \`$build_command\`
- Test command: \`$test_command\`
- Run command: \`$run_command\`
EOF
)

write_file "$target_dir/STARTUP.md" "$startup_content"
write_file "$target_dir/AGENTS.md" "$agents_content"
write_file "$target_dir/CODEX.md" "$codex_content"
write_file "$target_dir/session-summary.md" "$summary_content"
