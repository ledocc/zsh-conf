
source $(dirname ${0})/source_shocc.zsh

[[ -v LEDOCC_WORK_EXPORT__PROFILE_SOURCED ]] || source $(shocc__real_dirname $0)/source_all.profile


ledocc_work_export__dir=$(shocc__real_dirname $0)
source ${ledocc_work_export__dir}/oh-my-zsh/rc.zsh
source ${ledocc_work_export__dir}/zsh/source_all.zsh
unset ledocc_work_export_dir
