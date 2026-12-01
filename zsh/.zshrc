###############
## AUTOSTART ##
###############

# Attach to tmux first (replaces this shell, so nothing below runs twice)
source "$HOME/.tmux-auto.zsh"

# Powerlevel10k instant prompt: keep near the top, after anything that may prompt
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

#########
## ENV ##
#########

typeset -U path fpath # drop duplicate PATH / fpath entries

export EDITOR=nvim
export VISUAL=nvim
export SUDO_EDITOR=nvim
export MOZ_ENABLE_WAYLAND=1

# bun / pnpm / npm / pyenv / local bins
export BUN_INSTALL="$HOME/.bun"
export PNPM_HOME="$HOME/.local/share/pnpm"
export PYENV_ROOT="$HOME/.pyenv"
path=(
  $HOME/.local/bin
  $HOME/.npm-global/bin
  $BUN_INSTALL/bin
  $PNPM_HOME
  $PYENV_ROOT/shims
  $PYENV_ROOT/bin
  $path
)

#################
## ZINIT SETUP ##
#################

ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Auto clone zinit if it's not there yet
if [[ ! -d "$ZINIT_HOME" ]]; then
  mkdir -p "$(dirname $ZINIT_HOME)"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

source "${ZINIT_HOME}/zinit.zsh"

#########################
## POWERLEVEL10K SETUP ##
#########################

zinit ice depth=1; zinit light romkatv/powerlevel10k

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

#############
## PLUGINS ##
#############

# Extra completion definitions (must be on fpath before compinit)
zinit light zsh-users/zsh-completions

# Oh My Zsh snippets
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::archlinux
zinit snippet OMZP::command-not-found

#################
## COMPLETIONS ##
#################

# Run compinit once. Rebuild the dump at most once a day, otherwise load it as-is (fast).
autoload -Uz compinit
() {
  setopt local_options extended_glob
  local dump="${ZDOTDIR:-$HOME}/.zcompdump"
  if [[ -n $dump(#qN.mh+24) || ! -f $dump ]]; then
    compinit -d "$dump"
  else
    compinit -C -d "$dump"
  fi
}
zinit cdreplay -q

zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' # case-insensitive
zstyle ':completion:*' menu no                         # let fzf-tab handle the menu

# Order matters: fzf-tab after compinit, syntax-highlighting last
zinit light Aloxaf/fzf-tab
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting

# bun completions
[[ -s "$BUN_INSTALL/_bun" ]] && source "$BUN_INSTALL/_bun"

#############
## HISTORY ##
#############

HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

########################
## SHELL INTEGRATIONS ##
########################

command -v fzf >/dev/null && source <(fzf --zsh)       # Ctrl-R history, Ctrl-T files, Alt-C cd
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"
command -v pyenv >/dev/null && eval "$(pyenv init -)"

# yazi: `y` opens yazi and cd's into the folder you quit in
function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(command cat -- "$tmp")" && [[ -n "$cwd" && "$cwd" != "$PWD" ]]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

###########
## ALIAS ##
###########

alias ls='eza --width 100 --icons=always --sort=extension'
alias la='eza -la -g --icons'
alias vim='nvim'
alias cat='bat'
alias nf='clear && fastfetch'

# Git aliases
alias gcm="git commit -m"
alias gaa="git add ."
alias push="git push -u origin"
alias pull="git pull origin"
alias sw="git switch origin"
alias swc="git switch -c origin"
alias fetch="git fetch"
alias switch="git switch"
alias switchc="git switch -c"
