
__keepassxc__install__impl()
{
    setopt LOCAL_OPTIONS ERR_RETURN


    local version=$1
    local install_prefix=$2
    local sudo_cmd=$3

    local install_appimage_dir=${install_prefix}/app/keepassxc
    local install_bin_dir=${install_prefix}/bin

    local app_image_name=KeePassXC-${version}-x86_64.AppImage
    local url=https://github.com/keepassxreboot/keepassxc/releases/download/${version}/${app_image_name}
    local url_digest=${url}.DIGEST
    local url_sig=${url}.sig

    __keepassxc__install__impl__tmpdir=$(mktemp -d)
    pushd -q ${__keepassxc__install__impl__tmpdir}

    TRAPEXIT()
    {
	popd -q
	shocc__install__delete_tmpdir ${__keepassxc__install__impl__tmpdir}
	unset __keepassxc__install__impl__tmpdir
    }


    shocc__log_and_do \
	"Downloading keepassxc ${version}" \
	curl -C - -y 10 -L -O ${url} -O ${url_digest} -O ${url_sig} \

    shocc__log_and_do \
	"Checking files checksum" \
	shasum -a 256 -c ${app_image_name}.DIGEST \

    shocc__log_and_do \
	"Checking files signutare" \
	gpg --verify ${app_image_name}.sig ${app_image_name} \

    shocc__log_and_do \
	"Make keepassxc app image executable" \
	chmod 755 ${app_image_name}

    shocc__log_and_do \
	"Create app image install directory (\"${install_appimage_dir}\")" \
	${sudo_cmd} mkdir -vp ${install_appimage_dir}

    shocc__log_and_do \
	"Install keepassxc ${version} in \"${install_appimage_dir}\"" \
	${sudo_cmd} cp ${app_image_name} ${install_appimage_dir}


    shocc__log_and_do \
	"Make sure bin directory (\"${install_bin_dir}\") exists" \
	${sudo_cmd} mkdir -p ${install_bin_dir}

    shocc__log_and_do \
	"Create keepassxc symbolic link in \"${install_bin_dir}\"" \
	${sudo_cmd} ln -vsf ${install_appimage_dir}/${app_image_name} ${install_bin_dir}/keepassxc
}

keepassxc__install()
{
    __keepassxc__install__impl $1 ${HOME}/.local
}

keepassxc__install__root()
{
    __keepassxc__install__impl $1 /usr/local sudo
}
