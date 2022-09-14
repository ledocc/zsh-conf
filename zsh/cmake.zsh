#!/bin/zsh

export CMAKE_GENERATOR=Ninja
export CMAKE_CONFIG_TYPE=Release

cmake_clang_option='-DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang'
alias cmake_clang="cmake ${cmake_clang_option}"
alias ccmake_clang="ccmake ${cmake_clang_option}"
unset cmake_clang_option
