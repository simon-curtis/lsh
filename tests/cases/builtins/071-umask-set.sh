exec 2>&1
umask 022
umask
umask -S
umask -p
umask -pS
umask -S -p
for mask in 077 0 7 0027 1777 u=rwx,g=,o= u=rw,g=r,o= =r = + - +w a+x ug=rwx go-rwx u+x+w u=r-r g=u o=g,g=u =xo =og =rX a+X u=s +t g=x+w-x+r u==r; do
    umask 137
    umask -- "$mask"
    echo "$mask $? $(umask) $(umask -S)"
done
umask 022
umask -S 027
umask -S u=rwx,go=
umask -p 026
umask 033 044
umask
umask -- 011
umask
umask --
umask 1 && umask
umask --help | head -n 1
