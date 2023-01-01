# homegrown command to extract keychain access into env variables
export GITHUB_API_TOKEN=$(security find-internet-password -l github.com -w)
export JENKINS_API_TOKEN=$(security find-generic-password -s jenkins -w)

export RAILS_ENV=development
export KAFKA_CONSUMERS=kafka://kafka_broker:9092
export KAFKA_PRODUCERS=kafka://kafka_broker:9092


function gcom() {
  git fetch origin && git checkout origin/$(git remote show origin | grep "HEAD branch:" | awk '{ print $3 }')
}


if which direnv > /dev/null; then
  eval "$(direnv hook zsh)"
fi

if which nodenv > /dev/null; then
  eval "$(nodenv init -)"
fi

if which pyenv > /dev/null; then
  eval "$(pyenv init -)"
fi

if which rbenv > /dev/null; then
  eval "$(rbenv init -)"
fi

# FZF customization
export FZF_DEFAULT_OPTS='--height=90% --preview="cat {}" --preview-window=right:60%:wrap'
export FZF_DEFAULT_COMMAND='rg --files'
export FZF_CTRL_T_COMMAND='$FZF_DEFAULT_COMMAND'

# GPG
export GPG_TTY=$(tty)

# bundle open
export EDITOR=nvim
