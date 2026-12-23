# needs: file-modes
exec 2>&1
echo text > source
chmod 666 source
for mask in 000 022 077 777; do
    umask "$mask"
    echo "== $mask"
    touch touch
    mkdir mkdir
    mkdir -p parents
    echo text | tee tee > /dev/null
    echo text | tee -a tee-append > /dev/null
    cp source cp
    cp -p source cp-preserve
    sort -o sort source
    uniq source uniq
    sed -n 'w sed-write' source
    awk '{ print > "awk" }' source
    awk '{ print >> "awk-append" }' source
    awk 'BEGIN { system("touch awk-system") }'
    awk 'BEGIN { print "touch awk-pipe" | "sh" }'
    awk 'BEGIN { "umask" | getline mask; print mask }'
    mv "$(mktemp ./XXXXXX)" mktemp
    mv "$(mktemp -d ./XXXXXX)" mktemp-dir
    ln -s source link
    cp source edited
    chmod 640 edited
    sed -i s/text/word/ edited
    names="touch mkdir parents tee tee-append cp cp-preserve sort uniq sed-write awk awk-append awk-system awk-pipe mktemp mktemp-dir link edited"
    stat -c '%a %n' $names
    rm -rf $names
    for mode in +x +rwx -w =rw u=rw,+x a+w =X; do
        chmod 604 source
        chmod "$mode" source
        echo "$mode $(stat -c %a source)"
    done
    chmod 666 source
done
