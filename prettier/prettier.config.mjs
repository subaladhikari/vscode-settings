/** @type {import('prettier').Config} */
const config = {
  // Layout
  printWidth: 100,
  tabWidth: 2,
  useTabs: false,
  endOfLine: 'lf',

  // JavaScript and TypeScript
  arrowParens: 'always',
  bracketSpacing: true,
  objectWrap: 'preserve',
  quoteProps: 'as-needed',
  semi: true,
  singleQuote: true,
  trailingComma: 'all',

  // Experimental expression formatting
  experimentalOperatorPosition: 'start',
  experimentalTernaries: true,

  // HTML, JSX and Vue
  bracketSameLine: false,
  htmlWhitespaceSensitivity: 'css',
  jsxSingleQuote: false,
  singleAttributePerLine: true,
  vueIndentScriptAndStyle: false,

  // Markdown and embedded code
  proseWrap: 'always',
  embeddedLanguageFormatting: 'auto',

  // Formatting pragmas
  insertPragma: false,
  requirePragma: false,
};

export default config;
