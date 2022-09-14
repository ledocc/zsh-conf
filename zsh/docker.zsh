#!/bin/zsh


export DOCKER_MACHINE_ROOT=${HOME}/mbin/docker_machine
export PATH=${DOCKER_MACHINE_ROOT}:${PATH}

function docker__install_docker_machine()
{
    mkdir -p ${DOCKER_MACHINE_ROOT}

    local version=${1:-0.16.2}

    local base=https://github.com/docker/machine/releases/download/v${version}
    curl -L $base/docker-machine-$(uname -s)-$(uname -m) > ${DOCKER_MACHINE_ROOT}/docker-machine
    chmod u+x ${DOCKER_MACHINE_ROOT}/docker-machine
}

alias docker__run_with_ssh_agent="docker run --volume $SSH_AUTH_SOCK:/ssh-agent --env SSH_AUTH_SOCK=/ssh-agent"
