


shocc_include_file=$(dirname ${0})/shocc/shocc.sh

if [[ ! -f ${shocc_include_file} ]]
then
    echo "error : ${shocc_include_file} file not found."
    echo "did you clone shocc submodule ?"
    return 1
fi

SHOCC__LOG_AND_DO__DEFAULT_VERBOSITY=1
source ${shocc_include_file}


unset shocc_include_file

ledocc_work_export__dir=$(shocc__real_dirname $0)
source ${ledocc_work_export__dir}/oh-my-zsh/rc.zsh
source ${ledocc_work_export__dir}/zsh/source_all.zsh
unset ledocc_work_export_dir
