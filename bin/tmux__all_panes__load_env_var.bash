#!/usr/bin/env bash

set -e


current_session=$(tmux display-message -p '#{session_id}')
mapfile -t PANE_IDS < <(tmux list-panes -a -F "#D")

for pane_id in "${PANE_IDS[@]}"
do
    tmux send-keys -t "${pane_id}" "eval \$(tmux showenv -s -t \\${current_session})" Enter
done
