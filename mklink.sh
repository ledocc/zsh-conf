#!/bin/bash


THIS_SCRIPT_DIR=$(dirname $0)

if [ "$(uname)" == "Darwin" ] && [ ! -e $(which realpath) ]
then
    echo "$(basename $0): error: realpath executable required."
    echo "    install it with : brew install coreutils"
fi

ledocc__work__make_link()
{
    local source=$1
    local destination=${2:-${HOME}}
    
    [ "$(uname)" == "Linux" ]  && ln -ivsr ${THIS_SCRIPT_DIR}/${source} -t ${destination}
    
    if [ "$(uname)" == "Darwin" ]
    then
	THIS_SCRIPT_RESOLVED_DIR=$(realpath ${THIS_SCRIPT_DIR})
	
	ln -ivs ${THIS_SCRIPT_RESOLVED_DIR}/${source} ${destination}
    fi
}

ledocc__work__make_link .tmux.conf
ledocc__work__make_link .tmux
ledocc__work__make_link .gitconfig
