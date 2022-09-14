#!/bin/zsh


CURRENT_DIR=$(shocc__real_dirname $0)

alias mkClass="${CURRENT_DIR}/mkClass.sh"

cxx__cp_icecream()
{
    ic_package_name="icecream-cpp/0.3.1@"
    
    conan search ${ic_package_name} || conan install ${ic_package_name}
    local icecream_path=$(conan info --path ${ic_package_name} | grep package_folder | cut -d ':' -f2 | sed -e 's/^[[:space:]]*//')
    cp "${icecream_path}/include/icecream.hpp" .
}
