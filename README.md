# VS Code settings

My VS Code setup for JavaScript, TypeScript, React, Next.js and Shopify Liquid.

Install the extensions once. The user settings let each tool check the project before it runs.
Choose **one workspace setup per project** to enable formatting and fixes on save.

## Where the files go

| Source                                                     | Destination                                                                                                                         |
| ---------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------- |
| [vscode/](./vscode/)                                       | VS Code user settings and keyboard shortcuts for your active profile                                                                |
| [biome/](./biome/), [eslint/](./eslint/) or [oxc/](./oxc/) | One preset per project. Put `settings.json` and `extensions.json` in `.vscode/`. Put the selected tool configs in the project root. |
| [prettier/](./prettier/)                                   | Project root for projects using Prettier                                                                                            |
| [root/](./root/)                                           | Your home directory for Git and Windows Git Bash settings                                                                           |
| [agents/](./agents/)                                       | Project root for the coding assistant you use                                                                                       |
| [instructions/](./instructions/)                           | Custom instructions field in your assistant's preferences                                                                           |

## Set up VS Code once

1. Run **Preferences: Open User Settings (JSON)** from the Command Palette. Merge
   [vscode/settings.json](./vscode/settings.json) into that file.
2. Adjust `projectManager.git.baseFolders` and the Windows Git Bash path for your machine. The
   appearance settings use [Tokyo Night Web](https://github.com/subaladhikari/vscode-theme),
   Cascadia Code NF, Material Icon Theme and Material Product Icons. Install them or select your
   own.
3. Run **Preferences: Open Keyboard Shortcuts (JSON)**. Merge the entries from
   [keyboard.win.json](./vscode/keyboard.win.json) or
   [keyboard.mac.json](./vscode/keyboard.mac.json) into the existing array. VS Code reads the
   destination as `keybindings.json`.
4. Install the extensions for your chosen setup below. The user settings hide recommendation
   prompts, so check the linked extension lists even if VS Code doesn't prompt you.

For Shopify themes, install the Shopify Liquid extension (`Shopify.theme-check-vscode`). It remains
the formatter for Liquid files. Theme Check runs when you open or edit a file.

## Automatic activation

Keep the extensions enabled in VS Code. When updating an existing setup, remove the old `oxc.enable`
setting from both user and workspace settings. It overrides the separate Oxlint and Oxfmt switches.
Replace any old `oxc.requireConfig: false` setting with `true`. Remove old `eslint.validate` arrays
from user and workspace settings to let ESLint probe files. An explicit list overrides probing.

With just the user settings and no workspace overrides, opening a project gives you the following
behavior.

| Configuration found                                                            | What runs                                                                      |
| ------------------------------------------------------------------------------ | ------------------------------------------------------------------------------ |
| No tool config                                                                 | Biome and Oxlint stay idle. ESLint may probe files. Prettier skips formatting. |
| `biome.json` or `biome.jsonc`                                                  | Biome provides diagnostics.                                                    |
| `.oxlintrc.json`, `.oxlintrc.jsonc`, `oxlint.config.ts` or `oxlint.config.mts` | Oxlint reports issues as you type.                                             |
| ESLint installed and a matching config such as `eslint.config.js`              | ESLint checks supported files on save.                                         |
| `.prettierrc`, `prettier.config.mjs` or a `prettier` field in `package.json`   | Select Prettier with **Format Document With...** to format manually.           |
| Only `.oxfmtrc.json`                                                           | Oxfmt stays off until enabled in the workspace.                                |

ESLint has no `requireConfig` switch. Probing checks file support and may log a missing config.
Oxlint searches subfolders, so a nested config can start Oxlint in a monorepo. Multiple linters can
run when their configs coexist. Each preset below disables competing tools.

Format on save stays off globally. The Prettier extension ignores `.editorconfig` so that file alone
cannot enable formatting. This also means the extension skips EditorConfig values alongside a
Prettier config. The separate EditorConfig extension still works.

## Choose a project setup

Open the project root in VS Code. Create `.vscode/` there if needed. Copy the two linked files from
one row into that folder, keeping their names. If the files already exist, merge the settings and
recommendations. When switching presets, remove the old preset's tool switches, language-specific
formatters and save actions first. Keep unrelated project settings.

| Setup             | Copy into `.vscode/`                                                                  | What happens on manual save                                           |
| ----------------- | ------------------------------------------------------------------------------------- | --------------------------------------------------------------------- |
| Biome             | [settings.json](./biome/settings.json) · [extensions.json](./biome/extensions.json)   | Biome formats, applies fixes and organizes imports.                   |
| ESLint + Prettier | [settings.json](./eslint/settings.json) · [extensions.json](./eslint/extensions.json) | ESLint applies fixes, VS Code organizes imports and Prettier formats. |
| Oxc               | [settings.json](./oxc/settings.json) · [extensions.json](./oxc/extensions.json)       | Oxlint applies safe fixes and Oxfmt formats.                          |

All three keep format on paste off. For TypeScript projects, install TypeScript locally if needed.
The presets look for `node_modules/typescript/lib`. Run the commands below from the project root
using your project's package manager.

### React and Next.js

The standard Biome and Oxlint presets support React and allow native `<img>` elements. Accessibility
checks still apply. For Next.js, copy the matching extra file beside your main config in the project
root. Add the entry below at the top level of the main config. If you already use `extends`, append
the path to that array.

| Main config      | Extra file                                   | Entry in the main config            |
| ---------------- | -------------------------------------------- | ----------------------------------- |
| `biome.jsonc`    | [biome.next.jsonc](./biome/biome.next.jsonc) | `"extends": ["./biome.next.jsonc"]` |
| `.oxlintrc.json` | [oxlint.next.json](./oxc/oxlint.next.json)   | `"extends": ["./oxlint.next.json"]` |

These rules check Next.js image usage, client components, document imports and font loading. They
also allow async page and layout functions without an `await`.

### Formatting conventions

Biome, Oxfmt and Prettier use single quotes in JavaScript and TypeScript, double quotes in JSX and
trailing commas wherever supported. All three skip Shopify's `config/settings_data.json`. Biome
accepts comments and trailing commas in JSONC files and keeps `package.json` strict.

### Biome

Install `biomejs.biome` and copy [biome/biome.jsonc](./biome/biome.jsonc) to `biome.jsonc` in the
project root. The extension requires a configuration file. The supplied rules use Biome 2.6
features, including Tailwind class sorting for helpers such as `cn`, `clsx`, `cva` and `tv`. The
config uses Git ignore rules, so check that the project has a Git repository and a `.gitignore`.

```sh
npm install -D @biomejs/biome@2.6.12
npx biome check .
```

### ESLint + Prettier

Install `dbaeumer.vscode-eslint` and `esbenp.prettier-vscode`. Keep the project's ESLint config and
plugins. For a new project, run `npm init @eslint/config@latest` to generate them. This repository
provides the editor settings only for ESLint. The workspace uses `eslint.probe` to check which of
the listed languages your ESLint config supports.

Follow the [Prettier setup](#prettier) below, then run `npx eslint .` to check the project. ESLint
runs on save. Prettier handles formatting, including JS, JSX, TS and TSX.

### Oxc

Install `oxc.oxc-vscode`. Copy these two files to the **project root**, alongside `package.json`.
Keep their leading dots. Merge any existing project rules before replacing a file.

| File                                   | Purpose                                                                                                                           |
| -------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------- |
| [.oxlintrc.json](./oxc/.oxlintrc.json) | JS, TypeScript, React and accessibility rules, with overrides for tests, stories and declarations.                                |
| [.oxfmtrc.json](./oxc/.oxfmtrc.json)   | Two-space indentation, 100-column wrapping, single quotes in JS, double quotes in JSX, import sorting and Tailwind class sorting. |

The [Oxc workspace settings](./oxc/settings.json) disable Biome and enable Oxfmt for the listed
languages. Oxlint still requires a lint config. On manual save, Oxlint applies only safe fixes and
Oxfmt formats the file. Oxfmt can run with defaults if its config is missing.

```sh
npm install -D oxlint oxfmt
npx oxlint .
npx oxfmt --check .
```

### Prettier

Copy [prettier.config.mjs](./prettier/prettier.config.mjs) and
[.prettierignore](./prettier/.prettierignore) into the project root. Merge existing ignore patterns.
The ignore file skips build output, lockfiles, minified assets and Shopify's
`config/settings_data.json`.

```sh
npm install -D prettier@3
npx prettier --check .
```

To format on save with Prettier, install `esbenp.prettier-vscode` and merge this into
`.vscode/settings.json`. The ESLint preset already includes these settings.

```json
{
  "prettier.enable": true,
  "prettier.requireConfig": true,
  "prettier.useEditorConfig": false,
  "editor.defaultFormatter": "esbenp.prettier-vscode",
  "editor.formatOnSave": true
}
```

Edit `prettier.config.mjs` to change the style for both the editor and CLI. The extension uses
project configuration ahead of VS Code formatting options. For example, change `proseWrap` from
`'always'` to `'preserve'` to keep existing Markdown line breaks.

## Generate Git commit messages

The [user settings](./vscode/settings.json) include
`github.copilot.chat.commitMessageGeneration.instructions`. Sign in to GitHub Copilot in VS Code,
open **Source Control**, stage the changes you want to commit and select the sparkle icon beside the
commit message box. Review the draft before committing.

The instructions ask for a Conventional Commits subject with an imperative summary of up to 50
characters. The body explains the reason and impact in up to four emoji-ended bullets under 300
characters total. Issue and breaking-change footers are included only when applicable.

## Git, shell and repository files

| File                                 | How to use it                                                                                                                                                                                           |
| ------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [root/.gitconfig](./root/.gitconfig) | Review the name, email and Windows SSH path before merging into `~/.gitconfig`. The editor, diff and merge commands require `code` on your PATH.                                                        |
| [root/win.bashrc](./root/win.bashrc) | Merge into `~/.bashrc` in Windows Git Bash. Restart the shell or run `source ~/.bashrc` for Git aliases and a prompt showing the branch and Node version. Check for an existing `PROMPT_COMMAND` first. |
| [.editorconfig](./.editorconfig)     | Copy to the project root and install `EditorConfig.EditorConfig`. Sets UTF-8, LF, two-space indentation and a final newline. Preserves Markdown trailing spaces.                                        |
| [.gitignore](./.gitignore)           | Merge the Node dependency exclusions into the project's existing `.gitignore`.                                                                                                                          |

## Coding assistants

The [agents/](./agents/) folder holds project instruction templates. Both files currently contain
the same guidance. Choose the filename your assistant reads and merge the guidance with any existing
project instructions.

| Assistant                                 | Template                        | Destination                     |
| ----------------------------------------- | ------------------------------- | ------------------------------- |
| Codex and other tools that read AGENTS.md | [AGENTS.md](./agents/AGENTS.md) | `AGENTS.md` in the project root |
| Claude Code                               | [CLAUDE.md](./agents/CLAUDE.md) | `CLAUDE.md` in the project root |

If you use both tools, keep both copies in sync. Copilot's Source Control button uses the
[commit message instructions](#generate-git-commit-messages) in VS Code user settings.

## Personal instructions

Choose one template from [instructions/](./instructions/). Paste the body into your assistant's
custom instructions field. Leave out the Markdown heading and the blank line after it to stay within
the stated character limit.

| Template                                                | When to use it                              |
| ------------------------------------------------------- | ------------------------------------------- |
| [PERSONALIZATION.md](./instructions/PERSONALIZATION.md) | Full version for a 5,000-character field    |
| [COMPACT.md](./instructions/COMPACT.md)                 | Short version for a 1,500-character field   |
| [BACKUP.md](./instructions/BACKUP.md)                   | Earlier wording for reference or comparison |
