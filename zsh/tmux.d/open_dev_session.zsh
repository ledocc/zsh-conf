#!/bin/zsh


function tmux__open_dev_session
{
    if [[ $# -lt 2 ]]
    then
        echo "usage: $0 <workspace_dir> <project_name> [ session_name ]"
    fi

    local WORKSPACE_DIR=$1
    local PROJECT_NAME=$2
    local SESSION_NAME=${3:-${PROJECT_NAME}}
    local SOURCE_DIR=${WORKSPACE_DIR}/source/${PROJECT_NAME}
    local BUILD_DIR=${WORKSPACE_DIR}/build/${PROJECT_NAME}


    tmux__attach_if_exists ${SESSION_NAME} || return 0

    tmux new-session -s ${SESSION_NAME} -n "source" -d
    tmux new-window -t ${SESSION_NAME} -n "build"

    tmux send-key -t ${SESSION_NAME}:1 "cd ${SOURCE_DIR}" C-m
    tmux send-key -t ${SESSION_NAME}:2 "cd ${BUILD_DIR}" C-m

    tmux select-window -t ${SESSION_NAME}:2
    tmux__attach_if_exists ${SESSION_NAME} || return 1

    return 0
}
