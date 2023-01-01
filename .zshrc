export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="spaceship"
plugins=(git)

source $ZSH/oh-my-zsh.sh

# go export
export GOPATH=$HOME/go

# vs code alias
# alias code="code-insiders"

source ~/.bash_profile

# https://stackoverflow.com/questions/53979362/you-dont-have-path-in-your-path-gem-executables-will-not-run-while-using

#export GEM_HOME="$(ruby -e 'puts Gem.user_dir')"
#export PATH="$PATH:$GEM_HOME/bin"

# color schemas
export CLICOLOR=1
export TERM=xterm-256color

# alias neovim to vim
alias vim=nvim
