#!/bin/zsh

alias n='nvim'
alias grep='grep --color'


function clean_emacs_save()
{
    local dir=$1
    [[ $# == 0 ]] && dir=$(pwd)

    shocc__log_and_do "remove emacs' backup file in $dir" find -H $dir -iname '*~' -exec rm -vf {} \;
}

function clean_vim_save()
{
    local dir=$1
    [[ $# == 0 ]] && dir=$(pwd)

    shocc__log_and_do "remove vim's backup dir in $dir" find -H $dir -iname '~' -exec rm -rvf {} \;
}

function clean_vpp_save()
{
    local dir=$1
    [[ $# == 0 ]] && dir=$(pwd)

    shocc__log_and_do "remove Visual Paradigm's backup file in $dir" find -H $dir \( -iname '*vpp.bak_*' -o -iname '*vpp.vbak*' \) -exec rm -vf {} \;
}


function clean_git_orig()
{
    local dir=$1
    [[ $# == 0 ]] && dir=$(pwd)

    shocc__log_and_do "remove git's '.orig' file in $dir" find $dir -iname '*.orig' -exec rm -vf {} \;
}

function clean_python_cache()
{
    local dir=$1
    [[ $# == 0 ]] && dir=$(pwd)

    shocc__log_and_do "remove python __pycache__ directory in $dir" find -H $dir -depth -iname '__pycache__' -exec rm -rvf {} \;
    shocc__log_and_do "==>> remove python '.pyc' file in $dir" find -H $dir -depth -iname '*.pyc' -exec rm -vf {} \;
}

function clean_diff_rej()
{
    local dir=$1
    [[ $# == 0 ]] && dir=$(pwd)

    shocc__log_and_do "==>> remove diff's rejected file in $dir" find -H $dir -iname '*.rej' -exec rm -vf {} \;
}


function clean_all()
{
    clean_vim_save $1
    clean_emacs_save $1
    clean_git_orig $1
    clean_vpp_save $1
#    clean_python_cache $1
}


alias cca='clean_all'


# Some more alias to avoid making mistakes:
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'



function __replace_and_change_directory
{
    if [[ $# -lt 4 ]]
    then
        echo "$0: usage: $0 <command_name> <src_pattern> <src_path> <dst_pattern>"
        return 1
    fi

    command_name=$1
    src_pattern=$2
    src_path=$3
    dst_pattern=$4

    local dst_path=$(echo ${src_path} | sed "s/\/${src_pattern}\//\/${dst_pattern}\//")
    if [[ -d ${dst_path} ]]
    then
        echo "cd to ${dst_path}"
        cd ${dst_path}
    else
        echo "${command_name}: ${dst_path}: no such directory"
        return 1
    fi
}

function cds
{
    __replace_and_change_directory cd_src include "$(pwd)" src
}
function cdi
{
    __replace_and_change_directory cd_include src "$(pwd)" include
}

