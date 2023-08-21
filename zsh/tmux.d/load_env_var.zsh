
function tmux__load_env_var()
{
    eval $(tmux showenv -s)
}
