# Neovim

Modulär Neovim-konfiguration i Lua med LSP, completion, fuzzy finding och debugging.

## Installation

Kör `install.sh` från repots rot — den skapar symlinken `~/.config/nvim → dotfiles/nvim`.

Vid första start av Neovim installeras alla plugins automatiskt via Lazy, och alla LSP-servrar, formatters och debuggers via Mason.

**Krav:** Neovim 0.11+, en [Nerd Font](https://www.nerdfonts.com/) i terminalen.

## Språkstöd

Den här branchen (`mac-work`) är avskalad för Node-baserad utveckling.

| Språk | LSP | Formatter | Debugger |
|-------|-----|-----------|----------|
| TypeScript/JavaScript (Node, React) | vtsls, eslint | prettierd | js-debug-adapter |
| Angular | angularls | prettierd | js-debug-adapter |
| HTML/CSS/SCSS/Tailwind | html, cssls, tailwindcss | prettierd | — |
| JSON/YAML/Markdown | jsonls, yamlls | prettierd | — |
| Lua (bara för nvim-configen) | lua_ls | stylua | — |

ESLint kör `fixAll` vid sparning när eslint-servern är ansluten. Formatering sker via prettierd.

**TypeScript-specifikt** (`Space c…`): `co` organisera imports, `cM` lägg till saknade imports, `cu` ta bort oanvänt, `cF` fixa allt, `gS` gå till källdefinition.

**Debug:** `Space dc` → välj "Node: launch current file" eller "Node: attach to process" (starta processen med `node --inspect`).

## Viktigaste keybindings

Leader-knappen är `Space`. Tryck och vänta för att se alla tillgängliga kommandon via which-key.

| Tangent | Aktion |
|---------|--------|
| `Space ff` | Hitta filer |
| `Space fg` | Sök i filer (grep) |
| `Space pv` | Filutforskaren (Oil) |
| `Space h` | Harpoon-menyn |
| `Space H` | Lägg till fil i Harpoon |
| `Space 1–5` | Hoppa till Harpoon-fil |
| `gd` | Gå till definition |
| `gr` | Gå till referenser |
| `K` | Hover-dokumentation |
| `Space ca` | Kodåtgärder |
| `Space cr` | Byt namn på symbol |
| `gc` | Kommentera/avkommentera |

## Kommandon

| Kommando | Aktion |
|----------|--------|
| `:Mason` | Hantera LSP-servrar och verktyg |
| `:Lazy` | Hantera plugins |
| `:checkhealth` | Diagnostik |

## Felsökning

- **Plugins installeras inte** — kör `:Lazy sync`
- **LSP fungerar inte** — kör `:Mason` och kontrollera med `:LspInfo`
- **Brutna ikoner** — installera en Nerd Font och konfigurera terminalen att använda den
