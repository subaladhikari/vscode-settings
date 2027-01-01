# VS Code settings

My VS Code setup for JavaScript, TypeScript, React, Next.js and Shopify Liquid.

Install the extensions once, then choose **one workspace setup per project**. The user settings
leave Biome, ESLint, Oxc, Prettier and format on save off. A project's `.vscode/settings.json` turns
on the tools it needs.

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

## Choose a project setup

Open the project root in VS Code. Create `.vscode/` there if needed. Copy the two linked files from
one row into that folder, keeping their names. If the files already exist, merge the settings and
recommendations. Remove conflicting formatter assignments from any previous setup.

| Setup             | Copy into `.vscode/`                                                                  | What happens on manual save                                           |
| ----------------- | ------------------------------------------------------------------------------------- | --------------------------------------------------------------------- |
| Biome             | [settings.json](./biome/settings.json) · [extensions.json](./biome/extensions.json)   | Biome formats, applies fixes and organizes imports.                   |
| ESLint + Prettier | [settings.json](./eslint/settings.json) · [extensions.json](./eslint/extensions.json) | ESLint applies fixes, VS Code organizes imports and Prettier formats. |
| Oxc               | [settings.json](./oxc/settings.json) · [extensions.json](./oxc/extensions.json)       | Oxlint applies safe fixes and Oxfmt formats.                          |

All three keep format on paste off. For TypeScript projects, install TypeScript locally if needed.
The presets look for `node_modules/typescript/lib`. Run the commands below from the project root
using your project's package manager.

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
provides the editor settings only for ESLint. The languages listed in `eslint.validate` still need
matching support in your project's ESLint config.

Follow the [Prettier setup](#prettier) below, then run `npx eslint .` to check the project. ESLint
runs on save. Prettier handles formatting, including JS, JSX, TS and TSX.

### Oxc

Install `oxc.oxc-vscode`. The workspace enables both Oxlint and Oxfmt. Oxlint reports issues as you
type and limits automatic fixes to `safe_fix`. The extension can start without an Oxlint config. To
require one, set `oxc.requireConfig` to `true` in the workspace.

```sh
npm install -D oxlint oxfmt
npx oxlint .
npx oxfmt --check .
```

The [oxc](./oxc/) folder contains editor settings and extension recommendations. Keep any project
rules in the project's own Oxlint and Oxfmt configuration files.

### Prettier

Copy [prettier.config.mjs](./prettier/prettier.config.mjs) and
[.prettierignore](./prettier/.prettierignore) into the project root. Merge existing ignore patterns.
The ignore file skips build output, lockfiles, minified assets and Shopify's
`config/settings_data.json`.

```sh
npm install -D prettier@3
npx prettier --check .
```

For Prettier alone, install `esbenp.prettier-vscode` and merge this into `.vscode/settings.json`.
The ESLint preset already includes these settings.

```json
{
  "prettier.enable": true,
  "prettier.requireConfig": true,
  "editor.defaultFormatter": "esbenp.prettier-vscode",
  "editor.formatOnSave": true
}
```

Edit `prettier.config.mjs` to change the style for both the editor and CLI. The extension uses
project configuration ahead of VS Code formatting options. For example, change `proseWrap` from
`'always'` to `'preserve'` to keep existing Markdown line breaks.

## Snippets

Run **Snippets: Configure Snippets** in VS Code and open a user snippet file to locate the active
profile's snippets folder. Copy the files below into that folder, merging any existing entries. Type
a prefix in a matching file and select the suggestion.

| File                                                                | Examples                                                                        |
| ------------------------------------------------------------------- | ------------------------------------------------------------------------------- |
| [css.code-snippets](./snippets/css.code-snippets)                   | CSS and SCSS media queries, mixins and selectors (`media`, `mixin`)             |
| [global.code-snippets](./snippets/global.code-snippets)             | JS and TS imports, array operations and logging (`imp`, `arraymap`, `clog`)     |
| [react.code-snippets](./snippets/react.code-snippets)               | Components and hooks (`rfc`, `useState`)                                        |
| [next.code-snippets](./snippets/next.code-snippets)                 | Next.js pages, layouts and routes (`nextpage`, `nextlayout`)                    |
| [liquid.json](./snippets/liquid.json)                               | Shopify tags, filters and section settings (`render`, `_schema`)                |
| [instructions.code-snippets](./snippets/instructions.code-snippets) | JSON and JSONC instruction templates (`instruction-review`, `instruction-test`) |

## Git, shell and repository files

| File                                 | How to use it                                                                                                                                                                                           |
| ------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [root/.gitconfig](./root/.gitconfig) | Review the name, email and Windows SSH path before merging into `~/.gitconfig`. The editor, diff and merge commands require `code` on your PATH.                                                        |
| [root/win.bashrc](./root/win.bashrc) | Merge into `~/.bashrc` in Windows Git Bash. Restart the shell or run `source ~/.bashrc` for Git aliases and a prompt showing the branch and Node version. Check for an existing `PROMPT_COMMAND` first. |
| [.editorconfig](./.editorconfig)     | Copy to the project root and install `EditorConfig.EditorConfig`. Sets UTF-8, LF, two-space indentation and a final newline. Preserves Markdown trailing spaces.                                        |
| [.gitignore](./.gitignore)           | Merge the Node dependency exclusions into the project's existing `.gitignore`.                                                                                                                          |

## AI instructions

Review these templates and adapt them to the project before sharing them with a team.

- [AGENTS.md](./ai/AGENTS.md) and [CLAUDE.md](./ai/CLAUDE.md) contain coding and review guidance.
  Copy the file your assistant reads to the project root under its original name.
- [PERSONALIZATION.md](./ai/PERSONALIZATION.md) contains long and short versions for a custom
  instructions field. Choose the version that fits.
- [BACKUP.md](./ai/BACKUP.md) is an alternative instruction set for reference.
