#!/usr/bin/env bash

set -e


START_DIRECTORY=$(realpath "${1:?"missing target path"}")
shift
WINDOWS_NAME=$(basename "${START_DIRECTORY}")

tmux new-window \
    -c "${START_DIRECTORY}" \
    -n "${WINDOWS_NAME}" "${@}"

tmux split-window \
    -h \
    -c "${START_DIRECTORY}" \
    -d
