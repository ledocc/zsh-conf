#!/bin/zsh

[[ $is_linux = 1 ]] && export EDITOR="emacsclient -c"
[[ $is_msys = 1 ]] && export EDITOR="emacs"
