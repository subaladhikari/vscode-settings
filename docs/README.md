# Project Docs

Central index for project documentation. All project-related information lives in `docs/`.

## Overview

- What this project does, who it serves, and key goals.

## Architecture

- Repository layout, major modules, and data flow.

## Coding Guidelines

- [Writing code](./code-instructions.md)
- [Writing tests](./test-instructions.md)
- [Reviewing code](./review-instructions.md)
- [Commit messages](./commit-instructions.md)

## Sharing agent instructions

Keep shared rules in [AGENTS.md](../AGENTS.md) at the repository root. Copy the four guides
above into `docs/` and merge the rules with any existing instructions. For Claude Code, add
`@AGENTS.md` on its own line in the root [CLAUDE.md](../CLAUDE.md).

For Copilot, open the repository root in VS Code. Merge the commit and review entries from
[workspace settings](../.vscode/settings.json) into the project's `.vscode/settings.json`.
Both file paths resolve from the workspace root. No personal preset is required.

## Validation

- Commands and checks required to verify changes before committing.

## Development Workflow

- Branching, PR, release, and local dev steps.
