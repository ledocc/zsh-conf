#!/usr/bin/env bash

set -e

mapfile -t PANE_IDS < <(tmux list-panes -a -F "#D")
for pane_id in "${PANE_IDS[@]}"
do
    tmux send-keys -t "${pane_id}" "eval \$(tmux showenv -s)" C-m
done
