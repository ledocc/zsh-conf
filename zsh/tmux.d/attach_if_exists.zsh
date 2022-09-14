#!/bin/zsh


function tmux__attach_if_exists
{
    local SESSION_NAME=$1

    if tmux has-session -t ${SESSION_NAME}
    then
        echo "tmux attached to "\${SESSION_NAME}"\."
        tmux attach -t ${SESSION_NAME}
        return 0
    else
        echo "tmux not attached ..."
        return 1
    fi
}
