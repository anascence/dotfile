# Auto Install TPM
if [[ ! -d "$HOME/.tmux/plugins/tpm" ]]; then
    git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi

# Tmux Auto Start: attach to (or create) session 'shell'.
# `exec` replaces this shell, so detaching closes the window instead of
# dropping you into a bare zsh outside tmux.
if [[ -z "$TMUX" && -o interactive ]] && command -v tmux >/dev/null; then
    exec tmux new-session -A -s shell
fi
