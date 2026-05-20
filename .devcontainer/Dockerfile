FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends \
        bash-completion \
        curl \
        wget \
        git \
        unzip \
        zip \
        make \
        jq \
        tree \
        htop \
        tmux \
        ripgrep \
        fd-find \
        build-essential \
        libffi-dev \
        libyaml-dev \
        libssl-dev \
        libreadline-dev \
        zlib1g-dev \
        ca-certificates \
    && ln -sf "$(which fdfind)" /usr/local/bin/fd \
    && apt-get clean -y && rm -rf /var/lib/apt/lists/*

COPY --from=jdxcode/mise:latest /usr/local/bin/mise /usr/local/bin/mise

USER vscode

RUN echo 'export TERM=xterm-256color' >> /home/vscode/.bashrc \
    && echo 'eval "$(mise activate bash)"' >> /home/vscode/.bashrc \
    && echo 'eval "$(mise completion bash)"' >> /home/vscode/.bashrc \
    && echo 'export PATH="$HOME/.local/bin:$PATH"' >> /home/vscode/.bashrc \
    && echo '[[ -f /usr/share/bash-completion/bash_completion ]] && source /usr/share/bash-completion/bash_completion' >> /home/vscode/.bashrc
