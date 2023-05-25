
semver_file=$(realpath $(dirname ${0})/..)/external/semver-tool/src/semver

alias semver=${semver_file}

unset semver_file
