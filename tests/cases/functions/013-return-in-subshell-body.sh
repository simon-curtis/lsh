# a subshell body cannot change the caller
f() ( cd / ; v=inner; exit 4; )
v=outer; d=$PWD
f; echo $? $v
[ "$d" = "$PWD" ] && echo same-dir
