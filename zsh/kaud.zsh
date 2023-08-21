
function kaud__sync()
(
    set -x
    [[ $(hostname -s) == dev40-dev-gtr ]] || { echo "you must be on dev40."; return 1; }

    : ${KAUD_POST_INSTALL_PREFIX:?"KAUD_POST_INSTALL_PREFIX not defined"}
    : ${KAUD_INSTALL_PREFIX:?"KAUD_INSTALL_PREFIX not defined"}

    KAUD_INSTALL_DIR=${KAUD_INSTALL_PREFIX}/kaud

    chmod -R g-w,g+r,o+r ${KAUD_INSTALL_DIR}
    find ${KAUD_INSTALL_DIR} \
         -perm -u+x ! \( -perm -g+x -o -perm -o+x \) -exec chmod -v g+x,o+x {} \;

    rsync -aHcv --no-times --no-group --del ${KAUD_INSTALL_DIR} ${KAUD_POST_INSTALL_PREFIX}
)
