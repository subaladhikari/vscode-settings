# Agent instructions

Read [the project guide](./docs/README.md) and [setup instructions](./README.md) before editing.
This repository contains configuration templates. Edit the tracked files here. Leave installed
editor profiles and home-directory files alone unless the user asks to change them.

## Making changes

- Check both Windows and macOS files in `vscode/` and `root/` when changing shared behavior.
  Preserve platform-specific paths, shells, fonts and shortcuts.
- Keep format on save off globally. Each workspace preset selects one toolchain and disables
  competing tools. Keep Next.js rules opt-in and preserve Shopify Liquid formatting.
- Update [README.md](./README.md) when setup, file locations or behavior change. Keep project guides
  in `docs/` and link them from [the index](./docs/README.md). Keep shared agent rules here and
  tool-specific additions in the relevant tool's file.

## Validation and delivery

- Parse changed JSON and JSONC with the appropriate parser. Check settings against the relevant
  extension or tool schema. Test affected presets in a temporary project using the README steps.
- For documentation changes, verify relative links and imports. Review the diff and report what you
  tested, including any behavior you could not verify.
- When committing, follow the [commit guidelines](./docs/commit-instructions.md). Push only when the
  user requests it.
