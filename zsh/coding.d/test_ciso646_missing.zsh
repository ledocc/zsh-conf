#!/bin/zsh

test_ciso646_missing_script_path=$(dirname $0)/scripts/test_ciso646_missing.sh

alias cxx__find_missing_ciso646='find . -iregex ".*\.\(h\|hpp\|cpp\)" -exec ${test_ciso646_missing_script_path} {} \;'
