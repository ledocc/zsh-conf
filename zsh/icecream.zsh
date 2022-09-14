#!/bin/zsh

#set -x

HOSTNAME=$(hostname)
PROCESSOR=$(uname -m)

alias __icecc_get_gcc_version='/usr/bin/gcc --version | grep gcc | cut -d" " -f4'
alias __icecc_get_clang_version='/usr/bin/clang --version | grep version | cut -d" " -f3'

type gcc > /dev/null && ICECC__GCC_VERSION=$(__icecc_get_gcc_version)
type clang > /dev/null && ICECC__CLANG_VERSION=$(__icecc_get_clang_version)

ICECC__LOCAL_ENV_DIR=~/.icecc


export ICECC__GCC_VERSION_PACKAGE=${ICECC__LOCAL_ENV_DIR}/${HOSTNAME}-${PROCESSOR}-gcc-${ICECC__GCC_VERSION}.tar.gz
export ICECC__CLANG_VERSION_PACKAGE=${ICECC__LOCAL_ENV_DIR}/${HOSTNAME}-${PROCESSOR}-clang-${ICECC__CLANG_VERSION}.tar.gz

# disable since we use ccache
#export PATH=/usr/lib/icecc/bin:${PATH}



icecc__compute_num_core_available()
{
    if [[ $ICECC == 1 ]]
    then
	return 0
    fi

    NUM_PING=1
    TIMEOUT=1
    PING_PARAM="-c ${NUM_PING} -W ${TIMEOUT}"


    if [[ ${/sbin/ifconfig | grep 10.11.12 | wc -l} != 0 ]]
    then

        echo "test jeff"
        TEST_JEFF=`ping ${PING_PARAM} jeff.ovpn | grep '10.11.12.99):' | wc -l`
        echo "jeff ping = $TEST_JEFF"

        echo "test homer"
        TEST_HOMER=`ping ${PING_PARAM} homer.ovpn | grep '10.11.12.4):' | wc -l`
        echo "homer ping = $TEST_HOMER"

        echo "test mrburns"
        TEST_MRBURNS=`ping ${PING_PARAM} mrburns.ovpn | grep '10.11.12.2):' | wc -l`
        echo "mrburns ping = $TEST_MRBURNS"



        JEFF_CORE_AVAILABLE=10
        HOMER_CORE_AVAILABLE=6
        MRBURNS_CORE_AVAILABLE=6

        NUM_JOB=0


        if (( ${TEST_JEFF}    == ${NUM_PING} )); then (( NUM_JOB += ${JEFF_CORE_AVAILABLE} )); fi
        if (( ${TEST_HOMER}   == ${NUM_PING} )); then (( NUM_JOB += ${HOMER_CORE_AVAILABLE} )); fi
        if (( ${TEST_MRBURNS} == ${NUM_PING} )); then (( NUM_JOB += ${MRBURNS_CORE_AVAILABLE} )); fi

        if (( ${NUM_JOB} == 0 )); then NUM_JOB=1; fi


        export ICECC_NUM_CORE_AVAILABLE=${NUM_JOB}
    else
        export ICECC_NUM_CORE_AVAILABLE=6
    fi
}


alias icecc__enable='unset ICECC'
alias icecc__disable='export ICECC=no'


function icecc__use_gcc()
{
    export ICECC_VERSION=${ICECC__GCC_VERSION_PACKAGE}
    export ICECC_CC_COMPILER=gcc
    export ICECC_CC=gcc
    export ICECC_CXX_COMPILER=g++
    export ICECC_CXX=g++
}
function icecc_use_clang()
{
    export ICECC_VERSION=${ICECC__CLANG_VERSION_PACKAGE}
    export ICECC_CC=clang
    export ICECC_CC_COMPILER=clang
    export ICECC_CXX=clang++
    export ICECC_CXX_COMPILER=clang++
}

function icecc__set_scheduler()
{
    export USE_SCHEDULER=$1
}

function icecc__set_preferred_host()
{
    export ICECC_PREFERRED_HOST=$1
}


alias icecc__log_null='unset ICECC_DEBUG'
alias icecc__log_info='export ICECC_DEBUG=info'
alias icecc__log_warning='export ICECC_DEBUG=warning'
alias icecc__log_debug='export ICECC_DEBUG=debug'

alias icecc__update_env=${ICECC_LOCAL_ENV_DIR}/update_icecc_version.sh
alias icecc__icemon='icemon -n icecc'


#icecc_use_gcc
icecc__set_preferred_host mcbain
icecc__log_null
