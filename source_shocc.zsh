
shocc_include_file=$(dirname ${0})/shocc/shocc.sh

if [[ ! -f ${shocc_include_file} ]]
then
    echo "error : ${shocc_include_file} file not found."
    echo "did you clone shocc submodule ?"
    return 1
fi

source ${shocc_include_file}
unset shocc_include_file
