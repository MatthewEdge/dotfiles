#!/bin/sh

set -ex

# Attempts to automate many of the setup steps necessary for a fresh install. Also tries to manage
# the cross-distro changes so I can edit less when switching between distros.

# Pre-conf sudo 
sudo -v

# Current: deb based
PACKMGR="apt"
INSTALL="$PACKMGR install -y"
REMOVE="$PACKMGR remove -y"

# Base dependencies
sudo $INSTALL \
    fzf ripgrep \
    git \
    curl \
    unzip \
    build-essential \
    clang \
    llvm \
    gdb lldb \ # C debuggers
    exfalse # media meta editing

( export PACKMGR=$PACKMGR; export INSTALL=$INSTALL; export REMOVE=$REMOVE; \
    # Git / SSH base setup
    ./git.sh && \
    ./ssh.sh && \

    # Neovim setup
    ./install-nvim.sh \
)

# Golang
echo "Install Go from the main site."
echo "Go expected in /usr/local/bin/go as site describes."
read x
export PATH=$PATH:/usr/local/go/bin

go install github.com/go-delve/delve/cmd/dlv@latest

# Lastly - shell customizations
./symlink-config.sh

echo "Restart shell for changes to take effect"
