

if [[ $is_linux == 1 ]]
then
    systemctl --user --quiet is-active emacs.service || shocc__errcho "error: emacs server is not running."
#    alias e='emacsclient -nw'
else [[ $is_msys == 1 ]]
#    alias e='emacs' 
fi
