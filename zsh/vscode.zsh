


export VSCODE_DIR=${MBIN_DIR}/VSCode


export PATH=${VSCODE_DIR}/bin:${PATH}


vscode__install()
{
    local archive_path=/tmp/vscode.tar.gz

    shocc__log_and_do "Download last Visual Studio Code archive." curl -L "https://code.visualstudio.com/sha/download?build=stable&os=linux-x64" -o ${archive_path} || return 1


    local extract_dir
    extract_vscode()
    {
        extract_dir=$(mktemp -d)
        pv ${archive_path} | tar -xz -C ${extract_dir}
    }
    shocc__log_and_do "Extract Visual Studio Code archive." extract_vscode || return 2

    shocc__log_and_do "Remove previous Visual Studio Code installation." rm -rf ${VSCODE_DIR} || return 3
    shocc__log_and_do "Install new Visual Studio Code." mv -v ${extract_dir}/VSCode-linux-x64 ${VSCODE_DIR} || return 4
}

