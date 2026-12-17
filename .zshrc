export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="spaceship"
plugins=(git)

source $ZSH/oh-my-zsh.sh

# Shared aliases (also loaded for bash logins via ~/.bash_profile)
[[ -f ~/.aliases ]] && source ~/.aliases

# alias neovim to vim
alias vim=nvim

# Interactive-only helpers/hooks (login-only file is ~/.zprofile)
function gcom() {
  git fetch origin && git checkout origin/$(git remote show origin | grep "HEAD branch:" | awk '{ print $3 }')
}

if command -v direnv >/dev/null 2>&1; then
  eval "$(direnv hook zsh)"
fi

# Only meaningful with a real tty (plain $(tty) yields "not a tty" otherwise)
[[ -t 0 ]] && export GPG_TTY=$(tty)
