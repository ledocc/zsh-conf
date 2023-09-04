
__clear_emacs_save__find_opts='-iname *~ -exec rm -vf {} '\;
function clear_emacs_save()
{
    local dir=${1:-$(pwd)}

    shocc__log_and_do \
        "remove emacs' backup file in $dir" \
        find $dir $@ ${=__clear_emacs_save__find_opts}
}

__clear_vim_save__find_opts='-iname ~ -exec rm -rvf {} '\;
function clear_vim_save()
{
    local dir=${1:-$(pwd)}

    shocc__log_and_do \
        "remove vim's backup dir in $dir" \
        find $dir $@ ${=__clear_vim_save__find_opts}
}

function clear_vpp_save()
{
    local dir=${1:-$(pwd)}

    shocc__log_and_do \
        "remove Visual Paradigm's backup file in $dir" \
        find $dir $@ \( -iname '*vpp.bak_*' -o -iname '*vpp.vbak*' \) -exec rm -vf {} \;
}

__clear_git_orig__find_opts='-iname *.orig -exec rm -vf {} '\;
function clear_git_orig()
{
    local dir=${1:-$(pwd)}

    shocc__log_and_do \
        "remove git's '.orig' file in $dir" \
        find $dir $@ ${=__clear_git_orig__find_opts}
}

function clear_python_cache()
{
    local dir=${1:-$(pwd)}

    shocc__log_and_do \
        "remove python __pycache__ directory and .pic file in $dir" \
        find $dir \( -iname '__pycache__' -o -iname '*.pyc' \) -exec rm -vrf {} \;
}

__clear_patch_rej__find_opts='-iname *.rej -exec rm -vf {} '\;
function clear_patch_rej()
{
    local dir=${1:-$(pwd)}

    shocc__log_and_do \
        "==>> remove patch's rejected file in $dir" \
        find $dir $@ ${=__clear_git_orig__find_opts}
}

function clear_all__usage()
{
    echo "clear_all:"
    echo "search and remove emacs' backup, vim's backup and git's '.orig' file"
    echo "    -h                       : print this help"
    echo "    -e --exclude             : exclude_dir from search"

}

function clear_all()
{
    # parse args
    ARGS=$(getopt -o 'he:' -l 'exclude:' -- "${@}") || exit
    eval "set -- ${ARGS}"

    unset exclude_dir
    while true
    do
        case "$1" in
            -h)
                clear_all__usage
                return ;;
            -e)
                exclude_dir=$2
                shift 2;;
            --)
                shift; break;;
        esac
    done


    # use args
    local dir=${1:-$(pwd)}

    unset exclude_dir_opts
    if [[ -v exclude_dir ]]
    then
        [[ -d ${dir}/${exclude_dir} ]] || \
            { shocc__errcho "clear_all: error: ${dir}/${exclude_dir} : no such directory."; return; }

        exclude_dir_opts="-path '${dir}/${exclude_dir}' -prune -o"
    fi


    shocc__log_and_do \
        "remove emacs' backup, vim's backup and git's '.orig' file in $dir" \
        find $dir \
            ${=exclude_dir_opts} \
            ${=__clear_emacs_save__find_opts} -o \
            ${=__clear_vim_save__find_opts} -o \
            ${=__clear_git_orig__find_opts}
}

alias cca='clear_all'
