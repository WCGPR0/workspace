FROM alpine:edge

ENV SHELL zsh

RUN apk update && apk upgrade --no-cache
RUN apk add --no-cache \ 
    build-base \ 
    readline-dev \
    openssl-dev \
    zlib-dev \
    yaml-dev \
    bash \
    zsh \
    curl \
    git \
    neovim \
    fzf \
    go

WORKDIR /root
COPY .zprofile .zprofile
COPY .vimrc .vimrc
COPY .bash_profile .bash_profile

# rbenv

## Dependencies
RUN apk add --no-cache \
    libtool 

ENV RBENV_ROOT /.rbenv
ENV PATH "$RBENV_ROOT/shims:$RBENV_ROOT/bin:$PATH"

RUN apk add --no-cache \
    linux-headers \
    imagemagick-dev \    
    libffi-dev 

RUN git clone --depth 1 https://github.com/rbenv/rbenv.git ${RBENV_ROOT} \ 
&&  git clone --depth 1 https://github.com/rbenv/ruby-build.git ${RBENV_ROOT}/plugins/ruby-build
# git clone --depth 1 https://github.com/jf/rbenv-gemset.git ${RBENV_ROOT}/plugins/rbenv-gemset

## Sets the latest ruby version as the default
#RUN RUBY_VERSION=$(rbenv install -l | sed -n '/^[[:space:]]*[0-9]\{1,\}\.[0-9]\{1,\}\.[0-9]\{1,\}[[:space:]]*$/ h;${g;p;}'); \
RUN RUBY_VERSION=3.2.0; \
    rbenv install $RUBY_VERSION \
&&  rbenv global  $RUBY_VERSION

### nodenv kind of sucks with Alpine right now, see https://github.com/nodenv/node-build/issues/722
### Alpine uses musl libc, instead of glibc, which causes issues
# nodenv
ENV NODENV_ROOT /.nodenv
ENV PATH "$NODENV_ROOT/shims:$NODENV_ROOT/bin:$PATH"

RUN git clone --depth 1 https://github.com/nodenv/nodenv.git ${NODENV_ROOT} \ 
&&  git clone --depth 1 https://github.com/nodenv/node-build.git ${NODENV_ROOT}/plugins/node-build

### Hack to get a working node under nodenv using official apk, see notes above.
RUN apk add nodejs npm

RUN NODE_VERSION=/usr/bin/node --version | sed 's/[^0-9\.]*//g'; \
    mkdir -p ${NODENV_ROOT}/versions/${NODE_VERSION}/bin \
&&  ln -s /usr/bin/node /.nodenv/versions/${NODE_VERSION}/bin/node

#RUN nodenv install nightly \
#&&  nodenv global nightly

# pyenv
## Dependencies
RUN apk add --no-cache \
	sqlite-dev \
	bzip2-dev

ENV PYENV_ROOT /.pyenv 
ENV PATH "$PYENV_ROOT/shims:$PYENV_ROOT/bin:$PATH"

RUN git clone --depth 1 https://github.com/pyenv/pyenv.git ${PYENV_ROOT}

#RUN PYTHON_VERSION=$(pyenv install -l | sed -n '/^[[:space:]]*[0-9]\{1,\}\.[0-9]\{1,\}\.[0-9]\{1,\}[[:space:]]*$/ h;${g;p;}'); \
RUN PYTHON_VERSION=3.11.1; \
    pyenv install $PYTHON_VERSION \
&&  pyenv global  $PYTHON_VERSION

# nvim
RUN sh -c 'curl -fLo "${XDG_DATA_HOME:-$HOME/.local/share}"/nvim/site/autoload/plug.vim --create-dirs \
       https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'

## We're going to alias nvim as vim, and ~/.config/nvim/init.nvim is the config file for nvim, 
## so let's just reference the vim config for cross-compatability
RUN mkdir -p ~/.config/nvim
RUN echo 'source ~/.vimrc' > ~/.config/nvim/init.vim

RUN nvim +PlugInstall +qall

# Oh My Zsh
RUN sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
RUN git clone --depth=1 https://github.com/spaceship-prompt/spaceship-prompt.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/spaceship-prompt \
&&  ln -s "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/spaceship-prompt/spaceship.zsh-theme" "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/spaceship.zsh-theme"

COPY .zshrc .zshrc

WORKDIR /workspace

SHELL ["/bin/zsh"]
ENTRYPOINT ["/bin/zsh"]
