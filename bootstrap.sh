#!/usr/bin/env bash

cd "$(dirname "$0")"

OHMYZSH=".oh-my-zsh/"

# https: works on a fresh Mac before an SSH key is on GitHub
if [ ! -d "$OHMYZSH" ]; then
    git clone https://github.com/ohmyzsh/ohmyzsh.git $OHMYZSH
fi

git pull --rebase --autostash || true
for f in `find . -maxdepth 1 -name '\.*' -exec basename {} \; | grep -v '\(git\|\.\|gitignore\)$'`
do
    ln -fns $PWD/$f ~/$f
done

mkdir -p ~/.config/git && ln -fns "$PWD/git/ignore" ~/.config/git/ignore

# tools/worktree-setup.sh in the harness sources $NVM_DIR/nvm.sh; brew does not create it
if command -v brew >/dev/null 2>&1 && [ -s "$(brew --prefix nvm 2>/dev/null)/libexec/nvm.sh" ]; then
    mkdir -p ~/.nvm && ln -sfn "$(brew --prefix nvm)/libexec/nvm.sh" ~/.nvm/nvm.sh
fi
