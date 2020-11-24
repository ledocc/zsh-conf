#!/bin/sh


THIS_SCRIPT_DIR=$(dirname $0)
echo ${THIS_SCRIPT_DIR}

ledocc__work__make_link()
{
    local source=$1
    local destination=${2:-${HOME}}

    ln -ivsr ${THIS_SCRIPT_DIR}/${source} -t ${destination}
}


ledocc__work__make_link .tmux.conf
ledocc__work__make_link .gitconfig
