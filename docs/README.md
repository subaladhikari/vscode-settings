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

## Sharing Copilot instructions

Copy [the repository instructions](../.github/copilot-instructions.md) and the four guides
above into the same relative paths in the target repository. Merge existing instructions.
The repository file includes the core coding and testing rules.

Open the repository root in VS Code. Merge the commit and review entries from
[workspace settings](../.vscode/settings.json) into the project's `.vscode/settings.json`.
Both file paths resolve from the workspace root. No personal preset is required.

## Validation

- Commands and checks required to verify changes before committing.

## Development Workflow

- Branching, PR, release, and local dev steps.
