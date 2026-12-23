{
    umask 022
    for mask in 9 08 1x 0x1 10000 99999999999999999999 1,2 u u, u=r, ,u=r u=rz u=a z=r u:r r +1 u=r,g é=r u=é '' ' '; do
        umask "$mask"
        echo "$mask $? $(umask)"
    done
    for option in -x -Sx -w -1 --foo; do
        umask "$option"
        echo "$? $(umask)"
    done
} 2>&1 | tr '\0' '@' | sed 's/^.*umask: /umask: /'
