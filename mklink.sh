#!/bin/bash
set -e

. $(dirname $0)/shocc/shocc.sh

THIS_SCRIPT_DIR=$(shocc__get_this_script_dir)

ledocc__work__make_link()
{
    local source=$1
    local destination=$2

    [ "$(uname)" == "Linux" ] && ln -ivsr ${THIS_SCRIPT_DIR}/${source} -t ${destination}
    [ "$(uname)" == "Darwin" ] && ln -ivs ${THIS_SCRIPT_DIR}/${source} ${destination}

    return 0
}

ledocc__work__make_link tmux/.tmux.conf ${HOME}
ledocc__work__make_link tmux/.tmux ${HOME}
ledocc__work__make_link git/.gitconfig ${HOME}
