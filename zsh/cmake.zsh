

export CMAKE_GENERATOR=Ninja
export CMAKE_CONFIG_TYPE=RelWithDebInfo
export CMAKE_EXPORT_COMPILE_COMMANDS=ON

cmake_clang_option='-DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang'
alias cmake_clang="cmake ${cmake_clang_option}"
alias ccmake_clang="ccmake ${cmake_clang_option}"
unset cmake_clang_option

alias cmp="cmake --preset"
alias cmwp="cmake --workflow --preset"
alias cmbp="cmake --build --preset"

function cmake__install()
{
    setopt LOCAL_OPTIONS ERR_RETURN


    local version=${1:-3.26.4}
    local install_prefix=${2:-${LOCAL_APP_DIR}/cmake}

    local dir_name=cmake-${version}-linux-x86_64
    local archive=${dir_name}.tar.gz
    local digest_file=cmake-${version}-SHA-256.txt

    local url=https://github.com/Kitware/CMake/releases/download/v${version}/${archive}
    local url_digest=https://github.com/Kitware/CMake/releases/download/v${version}/${digest_file}

    cmake__install__tmpdir=$(mktemp -d)
    pushd -q ${cmake__install__tmpdir}

    TRAPEXIT()
    {
	popd -q
	rm -rf ${cmake__install__tmpdir}
	unset cmake__install__tmpdir
    }

    shocc__log_and_do \
	"Downloading cmake ${version}" \
	curl -C - -y 10 -L -O ${url} -O ${url_digest} \

    shocc__log_and_do \
	"Checking archive file" \
	shasum -c --ignore-missing ${digest_file} \

    shocc__log_and_do \
	"Create install directory" \
	mkdir -vp ${install_prefix}

    shocc__log_and_do \
	"Extract archive" \
	tar -C ${install_prefix} -xvf ${archive}

    shocc__log_and_do \
	"Remove previous symbolic link" \
	rm -vf ${install_prefix}/latest

    shocc__log_and_do \
	"Create symbolic link" \
	ln -s -r -v -f ${install_prefix}/${dir_name} ${install_prefix}/latest
}
