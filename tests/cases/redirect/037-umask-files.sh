# needs: file-modes
exec 2>&1
modes() {
    stat -c '%a %n' "$@"
    rm -rf "$@"
}
for mask in 000 077 027 137; do
    umask "$mask"
    echo "== $mask"
    echo text > out
    echo text >> append
    echo text >| clobber
    echo text &> both
    echo text &>> both-append
    : <> update
    exec 7> opened {named}> named
    exec 7>&- {named}>&-
    { echo text; } > group
    declare word=x > builtin
    modes out append clobber both both-append update opened named group builtin
    (: > subshell)
    : > stage | :
    : | : > last-stage
    word=$(: > substitution)
    : > job &
    wait
    /usr/bin/touch program
    sh -c ': > shell'
    env touch from-env
    echo from-xargs | xargs touch
    find . -maxdepth 0 -exec touch from-find \;
    modes subshell stage last-stage substitution job program shell from-env from-xargs from-find
done
umask 077
: > kept
umask 000
echo text >> kept
modes kept
