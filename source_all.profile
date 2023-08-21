

[[ ! -z "${LEDOCC_WORK_EXPORT__PROFILE_SOURCED}" ]] && return


source $(dirname ${0})/source_shocc.zsh

ledocc_work_export__dir=$(shocc__real_dirname $0)
source ${ledocc_work_export__dir}/zsh/source_all.profile

export LEDOCC_WORK_EXPORT__PROFILE_SOURCED=1

unset ledocc_work_export_dir
