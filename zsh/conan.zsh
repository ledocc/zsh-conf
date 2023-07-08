#!/bin/zsh


export CONAN_COLOR_DARK=1
export CONAN_DOCKER_USE_SUDO=False
export CONAN_PIP_COMMAND=pip3

export CONAN_CMAKE_GENERATOR=Ninja



function cpt__export()
{
    if [[ $# -lt 2 ]]
    then
        echo "cpt__export : no reference provided."
        echo "  usage : cpt__export <project> <version>"
    else
        echo "define conan env for $1/$2"
    fi

    export CONAN_REFERENCE=$1/$2
    export CONAN_USERNAME=ledocc
    export CONAN_LOGIN_USERNAME=ledocc
    export CONAN_CHANNEL=testing
    export CONAN_UPLOAD=https://api.bintray.com/conan/ledocc/public-conan
    export CONAN_GCC_VERSIONS=8
    export CONAN_PASSWORD=c65b9d9da47e1682df0152c6698192b20159ad7a
    export CONAN_BUILD_POLICY=missing
    export CONAN_BUILD_TYPES=Release
    export CONAN_ARCHS=x86_64
}

cpt__use_docker()
{
    export CONAN_DOCKER_IMAGE=conanio/gcc8
    export CONAN_USE_DOCKER=1
}



conan__set_conan_user_home()
{
    local dir=""
    if [ $# -eq 1 ]
    then
        case $1 in
            (/*) dir="$1" ;;
            (*)  dir=$(pwd)/"$1" ;;
        esac
    else
        dir=$(pwd)
    fi

    dir=$(realpath "$dir")
    pathchk -p "$dir"

    export CONAN_USER_HOME=${dir}
    shocc__log "set conan user home at \"${CONAN_USER_HOME}\"."
}

conan__set_log_level()
{
    local log_level="critical error warn info debug"

    if ! echo ${log_level} | grep -w -q $1
    then
	shocc__errcho "conan__log_level : invalid level \"$1\". Available levels are \"${log_level}\"."
	return 1
    fi

    export CONAN_LOGGING_LEVEL=$1
}


conan__init_conan_dev()
{
    conan__set_conan_user_home ${HOME}/work/conan
    export CONAN_HOOK_ERROR_LEVEL=40
}
