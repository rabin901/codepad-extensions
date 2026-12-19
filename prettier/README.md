# Prettier

CodePad ke liye Prettier formatter extension.

## Supported file extensions

- HTML: `.html`, `.htm`
- CSS: `.css`, `.scss`, `.less`
- JavaScript / TypeScript / React: `.js`, `.cjs`, `.es`, `.mjs`, `.jsx`, `.ts`, `.tsx`, `.mts`, `.cts`
- Frameworks: `.vue`, `.hbs`, `.handlebars`
- Data / markup: `.json`, `.md`, `.yaml`, `.yml`

## Install in Ubuntu / PRoot

```sh
sh setup.sh
```

## Format files

```sh
sh format.sh path/to/file.js
sh format.sh src/
```

Or run Prettier directly:

```sh
prettier --write path/to/file.js
```

The included `.prettierrc.json` is a starter configuration. Prettier uses its own parser
selection based on file extension. Files with unsupported syntax or invalid source may report
a parse error rather than being rewritten.
