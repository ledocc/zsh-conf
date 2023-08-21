#!/usr/bin/env bash

#set -x
function fix_perm__is_exec_file()
{
    ELF_FILE_RE="^ELF .*"
    SCRIPT_FILE_RE=".*, ASCII text executable\$"


    FILE=$(file -b "${file_path}")

    [[ ${FILE} =~ ${ELF_FILE_RE} ]] && return 0
    [[ ${FILE} =~ ${SCRIPT_FILE_RE} ]] && return 0
    return 1
}

function fix_perm__set_file_permission()
{
    local file_path; file_path=${1:?missing file path}
    local perm; perm=${2:?"missing simple file permission"}
    local xperm; xperm=${3:?"missing exec file permission"}

    if fix_perm__is_exec_file "${file_path}"
    then
        chmod ${VERBOSE_OPT} ${xperm} "${file_path}"
    else
        chmod ${VERBOSE_OPT} ${perm} "${file_path}"
    fi
}

function fix_perm__set_dir_permission()
{
    local dir_path; dir_path=${1:?missing dir path}
    local xperm; xperm=${2:?"missing dir permission"}

    chmod ${VERBOSE_OPT} ${xperm} "${dir_path}"
}

VERBOSE=""

path=${1:?missing file path}

if [[ -f "${path}" ]]
then
    fix_perm__set_file_permission "${path}" ${2} ${3}
elif [[ -d "${path}" ]]
then
    fix_perm__set_dir_permission "${path}" ${2}
fi
