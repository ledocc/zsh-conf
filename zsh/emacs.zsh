


systemctl --user --quiet is-active emacs.service || echo "error: emacs server is not running."


alias e='emacsclient -nw'

