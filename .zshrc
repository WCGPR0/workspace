export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="spaceship"
plugins=(git)

source $ZSH/oh-my-zsh.sh

# go export
export GOPATH=$HOME/go

# color schemas
export CLICOLOR=1
export TERM=xterm-256color
export COLORTERM=truecolor

# alias neovim to vim
alias vim=nvim

source ~/.bash_profile
