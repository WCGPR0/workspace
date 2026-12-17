# Universal environment (POSIX sh): sourced by ~/.zshenv (every zsh
# invocation, incl. non-interactive SSH one-shots) and ~/.bash_profile.
# Keep this file free of shell-specific syntax and side effects.

# Colours / editor
export TERM=xterm-256color
export COLORTERM=truecolor
export CLICOLOR=1
export EDITOR=nvim
export VISUAL=nvim

# Go binaries in ~/go/bin
export GOPATH="$HOME/go"
case ":$PATH:" in
  *":$GOPATH/bin:"*) ;;
  *) PATH="$GOPATH/bin:$PATH" ;;
esac
export PATH

# FZF customization
export FZF_DEFAULT_OPTS='--height=90% --preview="cat {}" --preview-window=right:60%:wrap'
export FZF_DEFAULT_COMMAND='rg --files'
export FZF_CTRL_T_COMMAND='$FZF_DEFAULT_COMMAND'

# App env defaults
export RAILS_ENV=development
export KAFKA_CONSUMERS=kafka://kafka_broker:9092
export KAFKA_PRODUCERS=kafka://kafka_broker:9092
