

function ldn
{
    objdump -x $1 |grep NEEDED
}
function ldl
{
    objdump -x $1 |less
}
function ldr
{
    objdump -x $1 |grep -e RPATH -e RUNPATH
}

