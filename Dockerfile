FROM alpine:edge

ENV SHELL zsh

RUN apk update && apk upgrade --no-cache
RUN apk add --no-cache \ 
    bash \
    zsh \
    curl \
    git \
    neovim \
    fzf \
    go \
    nodejs \
    npm \
    ruby \
    python3

WORKDIR /root
COPY .zprofile .zprofile
COPY .vimrc .vimrc
COPY .bash_profile .bash_profile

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
