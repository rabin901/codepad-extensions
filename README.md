# CodePad Extensions

- `index.json` – sab extensions ki list
- `<id>/manifest.json` – ek extension ki files
- Update karne par `version` dono jagah badhao.
- Command-based extensions (`lsp`, `agent`) me manifest me `install` (aur optional `uninstall`) shell commands hote hain jo Ubuntu ke andar chalte hain.

## Theme extension (`"type": "theme"`)
`manifest.json` me `themes` list. Har theme: `id`, `name`, `scope` (`app` ya `editor`), `dark`, `colors` (hex).
- `app` colors: background, surface, surfaceVariant, primary, onPrimary, primaryContainer, onPrimaryContainer,
  secondaryContainer, onSecondaryContainer, text, textSecondary, divider, tabStrip, activeTab, activeTabIndicator,
  activeLine, lineNumber, rail, railActivePill, accessoryBar, dirtyDot, error
- `editor` colors: background, foreground, gutter, gutterText, cursor, selection, activeLine, keyword, string,
  comment, number, function, tag, attribute, type, operator, constant
- Jo color na do wo default se aata hai. Install ke baad Settings -> App settings / Editor settings me theme list me dikhta hai.

## Agent extension (`"agent": { ... }` block)
Manifest me `agent` block ho to Agent list me alag agent ban jata hai (project folder me chalta hai):
- `name`, `subtitle`, `binary` (PATH me CLI ka naam), `run` (shell command, `{prompt}` zaroori, `{model}` optional),
  `modelFlag` (jaise `-m`), `models` (`[{"id","label"}]`), `defaultModel`.
- `install` / `uninstall` shell commands Ubuntu ke andar chalte hain.
- Optional `agent.api`: `baseUrl`, `modelsPath`, `authHeader`, `modelsFormat` (`google` ya `openai`), `modelFilter` (regex), `keyHint`.
  `api` ho to agent ke liye Base URL + API key chahiye: connect nahi hone par chat ki jagah Connect screen aati hai,
  tab khulne par saved key verify hoti hai, aur models API se fetch hokar model picker me aate hain.
- Optional `agent.env`: run se pehle export hone wale env vars (`{apiKey}`, `{baseUrl}` placeholders).
- Optional `agent.login`: `label`, `command` (terminal me interactive login chalta hai), `credentialsPath` (/root se relative; file banne par login complete),
  `env` (login mode me run se pehle export), `instructions`. Connect screen par login button aata hai.
