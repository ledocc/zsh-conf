#!/bin/bash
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
    local destination=$2

    [ "$(uname)" == "Linux" ] && ln -ivsr ${THIS_SCRIPT_DIR}/${source} -t ${destination}
    [ "$(uname)" == "Darwin" ] && ln -ivs ${THIS_SCRIPT_DIR}/${source} ${destination}

    return 0
}

if ! grep ${THIS_SCRIPT_DIRNAME}/source_all.zsh ~/.zshrc
then
    shocc__log "add \"source ${THIS_SCRIPT_DIR}/source_all.zsh\" on top of \"~/.zshrc\"."
    sed -i "1s#^#source ${THIS_SCRIPT_DIR}/source_all.zsh\n#" ~/.zshrc
fi


ledocc__work__make_link tmux/.tmux.conf ${HOME}
ledocc__work__make_link tmux/.tmux ${HOME}
ledocc__work__make_link git/.gitconfig ${HOME}
