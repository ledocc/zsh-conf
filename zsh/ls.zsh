

if [ ${is_darwin} ]
then
    export CLICOLOR=1

elif [ ${is_linux} ]
then
    export LS_OPTIONS='--color=auto'
    eval "`dircolors`"
fi

alias ls='ls $LS_OPTIONS'
alias ll='ls $LS_OPTIONS -lA'
alias l='ls $LS_OPTIONS -l'
