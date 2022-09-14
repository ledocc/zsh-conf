

if [[ ${is_darwin} -eq 1 ]]
then
    export CLICOLOR=1

elif [[ ${is_linux} -eq 1 ]]
then
    export LS_OPTIONS='--color=auto'
    eval "`dircolors`"
fi

alias ls='ls $LS_OPTIONS'
alias ll='ls $LS_OPTIONS -lA'
alias l='ls $LS_OPTIONS -l'
