if which direnv > /dev/null; then
  eval "$(direnv hook bash)"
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

## Green
alias kprod-green="kubectl --kubeconfig=$HOME/.kube/config-production-green-wms"
alias kstage-green="kubectl --kubeconfig=$HOME/.kube/config-staging-green-wms"
## Blue
alias kprod-blue="kubectl --kubeconfig=$HOME/.kube/config-production-blue-wms"
alias kstage-blue="kubectl --kubeconfig=$HOME/.kube/config-staging-blue-wms"

export RAILS_ENV=development
