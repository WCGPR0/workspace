# Login shells only (zsh): PATH/version-manager setup and machine secrets.
# Interactive-only config (prompt, aliases, direnv hook, GPG_TTY) belongs
# in ~/.zshrc; universal env belongs in ~/.profile (via ~/.zshenv).

# macOS-only: pull tokens from Keychain (no `security` cmd on Linux/Alpine)
if [[ "$OSTYPE" == darwin* ]] && command -v security >/dev/null 2>&1; then
  export GITHUB_API_TOKEN=$(security find-internet-password -l github.com -w 2>/dev/null)
  export JENKINS_API_TOKEN=$(security find-generic-password -s jenkins -w 2>/dev/null)
fi

# Version managers, if installed (no-ops in the Alpine container)
for _cmd in nodenv pyenv rbenv; do
  if command -v $_cmd >/dev/null 2>&1; then
    eval "$($_cmd init -)"
  fi
done
unset _cmd
