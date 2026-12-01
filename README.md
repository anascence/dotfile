# dotfile

My personal config files, managed with [GNU Stow](https://www.gnu.org/software/stow/).
Every top-level folder is a separate stow **package**: it mirrors the layout of your
home directory, and `stow <package>` symlinks its files into `~`.

| Package     | Links to                      | What it is                                   |
| ----------- | ----------------------------- | -------------------------------------------- |
| `zsh`       | `~/.zshrc`, `~/.tmux-auto.zsh` | zsh + zinit + powerlevel10k, aliases, env    |
| `tmux`      | `~/.tmux.conf`                | tmux + TPM, catppuccin theme                 |
| `nvim`      | `~/.config/nvim/`             | Neovim (lazy.nvim, LSP, treesitter, …)       |
| `fastfetch` | `~/.config/fastfetch/config.jsonc` | fastfetch system info                   |
| `kitty`     | `~/.config/kitty/kitty.conf`, `~/.local/share/applications/kitty.desktop` | kitty terminal: no title bar, launcher starts fullscreen |

---

## Quick start

```bash
# 1. Install stow + git
sudo pacman -S stow git        # Arch / CachyOS
brew install stow git          # macOS

# 2. Clone into your home directory (stow links into the PARENT of the repo)
git clone https://github.com/anascence/dotfile.git ~/dotfile
cd ~/dotfile

# 3. Preview, then stow the packages you want
stow -nv zsh tmux nvim         # dry run: shows what would be linked
stow zsh tmux nvim kitty fastfetch
```

> [!IMPORTANT]
> Stow refuses to overwrite real files. If `~/.zshrc`, `~/.tmux.conf` or
> `~/.config/nvim` already exist, back them up first:
>
> ```bash
> mv ~/.zshrc ~/.zshrc.bak
> ```

To unlink a package: `stow -D <package>`. To relink after adding files: `stow -R <package>`.

---

## Dependency tree

**Required** = the config breaks or errors without it.
**Optional** = only one feature needs it.

```text
all
├── stow
└── git

zsh
├── zsh
├── git, curl ............................ zinit clones itself + plugins on first launch
├── a Nerd Font .......................... powerlevel10k prompt icons
├── eza .................................. `ls` / `la` aliases
├── bat .................................. `cat` alias
├── fzf .................................. fzf-tab, history search
├── zoxide ............................... `z` jump
├── tmux ................................. every new shell auto-attaches to session `shell`
├── neovim ............................... `vim` alias, $EDITOR
└── optional
    ├── pkgfile (Arch) ................... OMZ command-not-found plugin
    ├── yazi ............................. `y` function (cd on exit)
    ├── pyenv ............................ loaded only if installed
    └── bun, pnpm ........................ PATH entries only

tmux
├── tmux >= 3.2
├── git .................................. TPM + plugins
├── a Nerd Font .......................... catppuccin status bar icons
└── optional
    └── acpi / upower .................... battery module (laptops)

nvim
├── neovim >= 0.12 ....................... nvim-treesitter `main` branch requires 0.12
├── git, curl, tar, unzip, gzip .......... lazy.nvim + Mason downloads
├── gcc (or clang), make ................. treesitter parsers, telescope-fzf-native, LuaSnip
├── tree-sitter-cli >= 0.26.1 ............ builds parsers (install via package manager, NOT npm)
├── ripgrep .............................. Telescope live_grep
├── fd ................................... Telescope find_files (faster)
├── a Nerd Font .......................... icons (vim.g.have_nerd_font = true)
├── Mason toolchains (LSPs/formatters auto-install on first launch)
│   ├── nodejs + npm ..................... pyright, html-lsp, bashls, prettierd
│   └── go ............................... gopls, goimports, gofumpt, goimports-reviser
└── optional
    ├── lazygit .......................... :LazyGit
    ├── typescript (npm -g) .............. typescript-tools.nvim
    └── Windsurf/Codeium account ......... AI completion (run :Codeium Auth)

kitty
├── kitty ................................ also provides the image protocol fastfetch uses
├── JetBrainsMono Nerd Font .............. icons in zsh, tmux and nvim
└── note ................................. fullscreen comes from the app launcher (.desktop);
                                           running plain `kitty` from a shell opens a normal window

fastfetch
├── fastfetch
└── a terminal with kitty image protocol . logo (kitty / WezTerm / Ghostty)
```

---

## Install dependencies

### Arch Linux / CachyOS

```bash
# core + zsh + tmux
sudo pacman -S stow git curl zsh tmux eza bat fzf zoxide pkgfile ttf-jetbrains-mono-nerd

# neovim
sudo pacman -S neovim gcc make tar unzip gzip tree-sitter-cli ripgrep fd \
               nodejs npm go lazygit

# terminal + fetch
sudo pacman -S kitty fastfetch

# optional
sudo pacman -S yazi
sudo pkgfile --update   # needed once for command-not-found
```

### macOS (Homebrew)

```bash
# core + zsh + tmux
brew install stow git zsh tmux eza bat fzf zoxide
brew install --cask font-jetbrains-mono-nerd-font

# neovim
brew install neovim tree-sitter-cli ripgrep fd node go lazygit
xcode-select --install   # provides clang + make

# terminal + fetch
brew install --cask kitty
brew install fastfetch

# optional
brew install yazi
```

> [!NOTE]
> On other distros, install the same packages with your package manager. Names
> may differ slightly, for example `fd-find` on Debian/Ubuntu.

---

## First-run setup

### zsh

```bash
chsh -s "$(command -v zsh)"   # make zsh your login shell, then log out and back in
```

The first launch is slow because zinit downloads powerlevel10k and the plugins.
The prompt look comes from `~/.p10k.zsh`, which is **not** in this repo, so it
stays per machine. Run `p10k configure` to create one.

### tmux

The prefix is **`Alt + j`**.

1. Start tmux. TPM is cloned automatically by `~/.tmux-auto.zsh`, or install it yourself:
   ```bash
   git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
   ```
2. Install the plugins: press **`prefix + I`** (capital i).
3. Reload the config: **`prefix + r`**.

### nvim

Open `nvim`. lazy.nvim installs itself and every plugin at the versions pinned
in `lazy-lock.json`. Mason then installs the LSPs and formatters in the background.

Check that everything is in place:

```vim
:checkhealth
:Lazy
:Mason
```
