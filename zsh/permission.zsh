

LEDOCC_WORK_EXPORT__FIX_PERM__SCRIPT_DIR=$(shocc__real_dirname $0)/permission.d
function fix_perm()
{
    local root_path root_path=${1:?"missing dir or file path"}
    local perm; perm=${2:-644}
    local xperm; xperm=${3:-755}

    if [[ -f ${root_path} ]]
    then
        ${LEDOCC_WORK_EXPORT__FIX_PERM__SCRIPT_DIR}/set_permission ${root_path} ${perm} ${xperm}
    elif [[ -d ${root_path} ]]
    then
        find ${root_path} \
             -type f -exec ${LEDOCC_WORK_EXPORT__FIX_PERM__SCRIPT_DIR}/fix_perm.zsh "{}" ${perm} ${xperm} \; \
             -o \
             -type d -exec ${LEDOCC_WORK_EXPORT__FIX_PERM__SCRIPT_DIR}/fix_perm.zsh "{}" ${xperm} \;
    fi
}
