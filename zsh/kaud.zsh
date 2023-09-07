
function p_kaud__is_install_hostname()
{
    [[ $(hostname -s) == dev40-dev-gtr ]] || [[ $(hostname -s) == dev80-dev-gtr ]]
}

function p_kaud__is_LEIA_hostname()
{
    [[ $(hostname -s) == dev80-dev-gtr ]]
}


function kaud__sync()
(
    set -x
    p_kaud__is_install_hostname || { echo "you must be on dev40 or dev80."; return 1; }

    : ${KAUD_POST_INSTALL_PREFIX:?"KAUD_POST_INSTALL_PREFIX not defined"}
    : ${KAUD_INSTALL_PREFIX:?"KAUD_INSTALL_PREFIX not defined"}

    KAUD_INSTALL_DIR=${KAUD_INSTALL_PREFIX}/kaud

    chmod -R g-w,g+r,o+r ${KAUD_INSTALL_DIR}
    find ${KAUD_INSTALL_DIR} \
         -perm -u+x \( ! -perm -g+x -o ! -perm -o+x \) -exec chmod -v g+x,o+x {} \;

    RSYNC_OPTS=( -aHcv --no-times --del )
    if p_kaud__is_LEIA_hostname
    then
	chown -R callu:eqp-dev-leia ${KAUD_INSTALL_DIR}
	RSYNC_OPTS+=( --group )
    else
	RSYNC_OPTS+=( --no-group )
    fi

    rsync "${RSYNC_OPTS[@]}" ${KAUD_INSTALL_DIR} ${KAUD_POST_INSTALL_PREFIX}
)
