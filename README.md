# Dotfiles — `mac-work`

Konfiguration för jobbdatorn (MacBook Pro, Ghostty) med fokus på Node-baserad utveckling.
Neovim, Tmux och Zsh — avskalade versioner av `main`-branchen.

## Snabbstart

```bash
git clone -b mac-work <repo-url> ~/dev/dotfiles
cd ~/dev/dotfiles
bash install.sh
```

## Vad installeras

**Symlinks**
| Fil | Destination |
|-----|-------------|
| `nvim/` | `~/.config/nvim` |
| `tmux/.tmux.conf` | `~/.tmux.conf` |
| `zsh/.zshrc` | `~/.zshrc` |

**Via Homebrew**
- neovim, tmux, git, ripgrep, fd, fzf, zoxide
- fnm (Node-versionshanterare) + Node.js LTS
- JetBrains Mono Nerd Font (välj den i Ghostty: `font-family = JetBrainsMono Nerd Font`)

LSP-servrar, formatters och debuggern installeras av Mason när Neovim startas första gången.

## Tips för Ghostty

I `~/.config/ghostty/config`:

```
font-family = JetBrainsMono Nerd Font
macos-option-as-alt = true
```

`macos-option-as-alt` behövs för att `Alt`-kombinationer (t.ex. fzf `Alt+C`) ska fungera.

## SSH-nycklar

macOS har en egen ssh-agent, så `.zshrc` startar ingen. Lägg till i `~/.ssh/config`:

```
Host *
  UseKeychain yes
  AddKeysToAgent yes
  IdentityFile ~/.ssh/id_ed25519
```

## Jobbspecifika inställningar

Lägg tokens, proxy, extra PATH m.m. i `~/.zshrc.local` — den läses in sist och ligger utanför git.

## Konfigurationer

- [Neovim](./nvim/README.md)
- [Zsh](./zsh/README.md)
- Tmux — se kommentarer i `tmux/.tmux.conf`
