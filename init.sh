#!/usr/bin/env bash

set -e
#set -x

THIS_SCRIPT_DIR=$(realpath ${BASH_SOURCE[0]%/*})
THIS_SCRIPT_DIRNAME=$(basename ${THIS_SCRIPT_DIR})

SHOCC_INCLUDE_FILE="${THIS_SCRIPT_DIR}/shocc/shocc.sh"
if [[ ! -f "${SHOCC_INCLUDE_FILE}" ]]
then
    git -C ${THIS_SCRIPT_DIR} submodule update --init
fi

source "${SHOCC_INCLUDE_FILE}"


ledocc__work__make_link()
{
    local source=$1
    local destination_dir=$2
    local destination=${destination_dir}/$(basename ${source})

    [[ ${source} -ef ${destination} ]] &&
	[[ -h ${destination} ]] &&
	return 0

    if [[ "$(uname)" == "Linux" ]] || [[ "$(uname -o)" == "Msys" ]]
    then
	    ln -ivsr ${source} -t ${destination_dir}
    fi
    [ "$(uname)" == "Darwin" ] && ln -ivs ${source} ${destination_dir}

    return 0
}

function ledocc__work__add_source_all()
{
    local dst_file=$1
    local source_all_file=$2

    [ -f ${dst_file} ] || echo > ${dst_file}
    if ! grep ${source_all_file} ${dst_file} &> /dev/null
    then
	shocc__log "add \"source ${source_all_file}\" on top of \"${dst_file}\"."
	sed -i "1s#^#source ${source_all_file}\n#" ${dst_file}
	echo "You have to source your ${dst_file}."
    fi
}


if [[ "${THIS_SCRIPT_DIR}" -ef "${HOME}/.ledocc_work_export" ]]
then
    LEDOCC_WORK_EXPORT_BASE_DIR="${HOME}/.ledocc_work_export"
else
    LEDOCC_WORK_EXPORT_BASE_DIR="${THIS_SCRIPT_DIR}"
fi

ledocc__work__add_source_all ~/.zprofile ${LEDOCC_WORK_EXPORT_BASE_DIR}/source_all.profile
ledocc__work__add_source_all ~/.zshrc ${LEDOCC_WORK_EXPORT_BASE_DIR}/source_all.zsh


ledocc__work__make_link ${THIS_SCRIPT_DIR}/tmux/.tmux.conf ${HOME}
ledocc__work__make_link ${THIS_SCRIPT_DIR}/tmux/.tmux ${HOME}
ledocc__work__make_link ${THIS_SCRIPT_DIR}/git/.gitconfig ${HOME}
ledocc__work__make_link ${THIS_SCRIPT_DIR}/emacs/elisp ${HOME}/.emacs.d
ledocc__work__make_link ${THIS_SCRIPT_DIR}/emacs/init.el ${HOME}/.emacs.d
ledocc__work__make_link ${THIS_SCRIPT_DIR}/emacs/mode ${HOME}/.emacs.d
ledocc__work__make_link ${THIS_SCRIPT_DIR}/nvim ${HOME}/.config
