#!/bin/bash

cd "$(dirname "$0")/.." || exit
mkdir -p "$HOME/.local/scripts" "$HOME/.config"

[ "$1" == "cp" ] && alias ln="cp"

# less
ln -f config/lessrc "$HOME/.config"

# clang-format
if command -v nvim >/dev/null && command -v clang-format >/dev/null; then
    cp config/clang-format ~/.clang-format
fi


# vim
if command -v vim >/dev/null; then
    rm -rf "$HOME/.vim"
    ln -s "$(realpath vim)" "$HOME/.vim"
fi
if command -v nvim >/dev/null; then
    mkdir -p config
    rm -rf "$HOME/.config/nvim"
    ln -s "$(realpath nvim)" "$HOME/.config/nvim"
fi
if command -v clion >/dev/null; then
    ln -f intellij/ideavimrc "$HOME/.ideavimrc"
fi
if command -v code >/dev/null; then
    ln -f vscode/vscodevimrc "$HOME/.vscodevimrc"
fi

# lf
if command -v lf >/dev/null; then
    mkdir -p "$HOME/.config/lf"
    ln -f config/lfrc "$HOME/.config/lf"
    # ln -f lf/lf_kitty_preview "$HOME/.local/scripts"
    # ln -f lf/lf_kitty_clean "$HOME/.local/scripts"
    # ln -f lf/_lfip "$HOME/.local/scripts"
fi

# shell
ln -f shell/bashrc "$HOME/.bashrc"
ln -f shell/aliasrc "$HOME/.config"
ln -f shell/st "$HOME/.local/scripts"
command -v zsh >/dev/null && ln -f shell/zshrc "$HOME/.zshrc"

# tmux
command -v tmux >/dev/null && ! [ -f ~/.tmux.conf ] \
    && cp -f tmux/tmux.conf "$HOME/.tmux.conf"

# python
mkdir -p "$HOME/.ipython/profile_default"
ln -f python/ipython_config.py "$HOME/.ipython/profile_default"
ln -f python/flake8 "$HOME/.config"

# kitty
if command -v kitty >/dev/null; then
    mkdir -p "$HOME/.config/kitty"
    ln -f config/kitty.conf "$HOME/.config/kitty"
fi

# zathura
if command -v zathura >/dev/null; then
    mkdir -p "$HOME/.config/zathura"
    ln -f config/zathurarc "$HOME/.config/zathura/zathurarc"
fi

# mpv
if command -v mpv >/dev/null; then
    ln -f config/mpv.conf "$HOME/.config/mpv.conf"
fi
[ "$1" == "cp" ] && unalias ln

cd - > /dev/null || exit
