
KEEPASSXC_ROOT=${HOME}/.local/install/keepassxc

__keepassxc__delete_version()
{
    local version=$1
    rm -vf ${KEEPASSXC_ROOT}/KeePassXC-${version}-x86_64.AppImage*
}
__keepassxc__error()
{
    local version=$1
    local message=$2
    echo **** error: ${message}
    __keepassxc__delete_version ${version}
}

__keepassxc__install__impl()
{
    local version=$1
    local install_prefix=$2
    local sudo_cmd=$3

    local install_appimage_dir=${install_prefix}/install/keepassxc
    local install_bin_dir=${install_prefix}/bin
    
    local app_image_name=KeePassXC-${version}-x86_64.AppImage
    local url=https://github.com/keepassxreboot/keepassxc/releases/download/${version}/${app_image_name}
    local url_digest=${url}.DIGEST
    local url_sig=${url}.sig

    local tmpdir=$(mktemp -d)
    pushd ${tmpdir}
    curl -C - -y 10 -L -O ${url} -O ${url_digest} -O ${url_sig} || { __keepassxc__error ${version} "download fail"; return 1 }
    shasum -a 256 -c ${app_image_name}.DIGEST || { __keepassxc__error ${version} "digest check fail"; return 2 }
    gpgv --keyring ~/.gnupg/pubring.gpg ${app_image_name}.sig ${app_image_name} || { __keepassxc__error ${version} "gpg signature check fail"; return 3 }
    rm -fv keepassxc ${app_image_name}.{DIGEST,sig}
    chmod 755 ${app_image_name}
    ${sudo_cmd} mkdir -p ${install_appimage_dir}
    ${sudo_cmd} cp ${app_image_name} ${install_appimage_dir}
    popd > /dev/null
    rm -rf ${tmpdir}

    ${sudo_cmd} mkdir -p ${install_bin_dir}
    ${sudo_cmd} rm -f ${install_bin_dir}/keepassxc
    ${sudo_cmd} ln -vs ${install_appimage_dir}/${app_image_name} ${install_bin_dir}/keepassxc
}

keepassxc__install()
{
    __keepassxc__install__impl $1 ${HOME}/.local
}

keepassxc__install__root()
{
    __keepassxc__install__impl $1 /usr/local sudo
}
