#!/bin/bash

echo -ne '\n"""""""""""""""""""""""""""""""""""" REMAPS """""""""""""""""""""""""""""""""""""\n\n'
cat ~/.dotfiles/vim/remaps.vim
echo -ne '\n"""""""""""""""""""""""""""""""""""" OPT """"""""""""""""""""""""""""""""""""""""\n\n'
cat ~/.dotfiles/vim/opt.vim
sed '1,4d' ~/.dotfiles/vim/vimrc
# echo -ne '\n""""""""""""""""""""""""""""""""""" PLUGINS """"""""""""""""""""""""""""""""""""\n\n'
# cat ~/.dotfiles/vim/plugins.vim
