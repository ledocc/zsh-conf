

is_darwin=0
is_linux=0


if [[ "$(uname)" == "Darwin" ]]
then
    is_darwin=1
    echo I am a darwinien
elif [[ "$(uname)" == "Linux" ]]
then
    is_linux=1
    echo I am a linuxien
fi


export is_darwin
export is_linux
