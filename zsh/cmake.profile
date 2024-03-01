

export CMAKE_DIR=${LOCAL_APP_DIR}/cmake/latest
export PATH=${CMAKE_DIR}/bin${PATH:+:${PATH}}
export EMACSLOADPATH=${CMAKE_DIR}/share/emacs/site-lisp${EMACSLOADPATH:-:${EMACSLOADPATH}}
