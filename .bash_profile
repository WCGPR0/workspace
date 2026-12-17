# Bash login shim: universal env + shared aliases.
# (zsh equivalents: ~/.zshenv -> ~/.profile, ~/.zshrc -> ~/.aliases)
[ -f "$HOME/.profile" ] && . "$HOME/.profile"
[ -f "$HOME/.aliases" ] && . "$HOME/.aliases"
