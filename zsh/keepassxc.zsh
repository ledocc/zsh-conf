
__keepassxc__install__delete_tmpdir()
{
    local version=$1
    local tmpdir=$2
    
    popd > /dev/null
    rm -rf ${tmpdir}
}

__keepassxc__error()
{
    local version=$1
    local tmpdir=$2
    local message=$3
    
    shocc__errcho "**** error: ${message}"
    __keepassxc__install__delete_tmpdir ${version} ${tmpdir}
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
    pushd ${tmpdir} > /dev/null
    
    shocc__log_and_do \
	"Downloading keepassxc ${version} ..." \
	curl -C - -y 10 -L -O ${url} -O ${url_digest} -O ${url_sig} \
	|| { __keepassxc__error ${version} ${tmpdir} "download fail"; return 1 }

    shocc__log_and_do \
	"Checking files checksum ..." \
	shasum -a 256 -c ${app_image_name}.DIGEST \
	|| { __keepassxc__error ${version} ${tmpdir} "digest check fail"; return 2 }
    
    shocc__log_and_do \
	"Checking files signutare ..." \
	gpgv --keyring ~/.gnupg/pubring.kbx ${app_image_name}.sig ${app_image_name} \
	|| { __keepassxc__error ${version} ${tmpdir} "gpg signature check fail"; return 3 }
    
    shocc__log_and_do \
	"Remove checksum and signature files ..." \
	rm -fv keepassxc ${app_image_name}.{DIGEST,sig}
    
    chmod 755 ${app_image_name}
    
    shocc__log_and_do \
	"Create install directory ..." \
	${sudo_cmd} mkdir -p ${install_appimage_dir}
    
    shocc__log_and_do \
	"Install keepassxc ${version} in ${install_appimage_dir}" \
	${sudo_cmd} cp ${app_image_name} ${install_appimage_dir}
    
    __keepassxc__install__delete_tmpdir ${version} ${tmpdir}

    ${sudo_cmd} mkdir -p ${install_bin_dir}
    ${sudo_cmd} rm -f ${install_bin_dir}/keepassxc
    
    shocc__log_and_do \
	"Create keepassxc symbolic link in ${install_bin_dir} ..." \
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
