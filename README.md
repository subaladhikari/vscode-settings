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
| [root/](./root/)                                           | Your home directory for Git, Windows Git Bash or macOS Zsh settings                                                                 |
| [docs/](./docs/README.md)                                  | [Shared Copilot guides and setup](./docs/README.md#sharing-copilot-instructions)                                                      |
| [.github/copilot-instructions.md](./.github/copilot-instructions.md) | Repository guidance for writing code and tests |
| [.vscode/settings.json](./.vscode/settings.json)           | Workspace settings for Copilot commit messages and selection reviews |
| [instructions/](./instructions/)                           | Custom instructions field in your assistant's preferences                                                                           |
