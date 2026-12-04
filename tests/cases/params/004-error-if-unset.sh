# ${x:?msg} aborts a non-interactive shell
e=
( : ${e?fine}; echo ok ) 2>/dev/null
( : ${e:?boom}; echo not-reached ) 2>/dev/null
[ $? -ne 0 ] && echo failed
s=val; echo ${s:?unused}
( : ${nope?}; echo not-reached ) 2>/dev/null || echo failed2
exec 2>/dev/null
: ${missing:?stop here}
echo not-reached
