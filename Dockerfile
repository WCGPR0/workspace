FROM alpine:edge

ENV SHELL=zsh

RUN apk update && apk upgrade --no-cache
# Dev tools + everything the lazy.nvim config shells out to:
# ripgrep/fd (Telescope), build-base + tree-sitter-cli + tar (treesitter
# parsers, telescope-fzf-native), github-cli (gh.nvim), gopls /
# lua-language-server / rust-analyzer + cargo (LSP), unzip (tooling)
RUN apk add --no-cache \
    bash \
    zsh \
    curl \
    git \
    tar \
    unzip \
    neovim \
    fzf \
    ripgrep \
    fd \
    build-base \
    tree-sitter-cli \
    github-cli \
    go \
    gopls \
    nodejs \
    npm \
    ruby \
    ruby-dev \
    python3 \
    cargo \
    rust-analyzer \
    lua-language-server

# LSP servers not packaged for Alpine (binaries guarded in lsp.lua)
RUN npm install -g pyright bash-language-server
RUN gem install bundler ruby-lsp

# Shell env: universal (.profile via .zshenv), login (.zprofile), aliases
WORKDIR /root
COPY .profile .profile
COPY .zshenv .zshenv
COPY .zprofile .zprofile
COPY .bash_profile .bash_profile
COPY .aliases .aliases

# nvim: lazy.nvim config (./nvim mirrors live ~/.config/nvim)
COPY nvim ./.config/nvim
RUN nvim --headless "+Lazy! sync" +qa
# Install treesitter parsers sequentially: parallel `tree-sitter build`
# invocations exceed the CLI's 30s build lock and fail with stale locks.
RUN for p in bash c go json lua markdown markdown_inline python ruby rust sql toml vim vimdoc yaml; do \
      rm -f $HOME/.cache/tree-sitter/lock/*.lock; \
      TREESITTER_PARSERS=$p TREESITTER_SYNC_INSTALL=1 nvim --headless +qa; \
      test -f $HOME/.local/share/nvim/site/parser/$p.so || { echo "missing treesitter parser: $p"; exit 1; }; \
    done

# Oh My Zsh
RUN sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
RUN git clone --depth=1 https://github.com/spaceship-prompt/spaceship-prompt.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/spaceship-prompt \
&&  ln -s "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/spaceship-prompt/spaceship.zsh-theme" "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/spaceship.zsh-theme"

COPY .zshrc .zshrc

WORKDIR /workspace

SHELL ["/bin/zsh"]
ENTRYPOINT ["/bin/zsh"]
