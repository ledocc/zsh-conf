
function docker__install_docker_machine()
{
    mkdir -p ${DOCKER_MACHINE_ROOT}

    local version=${1:-0.16.2}

    local base=https://github.com/docker/machine/releases/download/v${version}
    curl -L $base/docker-machine-$(uname -s)-$(uname -m) > ${DOCKER_MACHINE_ROOT}/docker-machine
    chmod u+x ${DOCKER_MACHINE_ROOT}/docker-machine
}

function docker__run_with_ssh_agent
{
    local ssh_auth_sock=/tmp/ssh-agent.sock
    
    docker run \
           --volume ${SSH_AUTH_SOCK}:${ssh_auth_sock} \
           --env SSH_AUTH_SOCK=${ssh_auth_sock} \
           "$@"
}
