#!/bin/zsh

alias n='nvim'
alias grep='grep --color'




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
    __replace_and_change_directory cds include "$(pwd)" src
}
function cdi
{
    __replace_and_change_directory cdi src "$(pwd)" include
}
