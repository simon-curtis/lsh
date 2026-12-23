# needs: file-modes
exec 2>&1
umask 022
mkdir plain shared
chmod 2777 shared
for mask in 022 077 777; do
    umask "$mask"
    for mode in 755 0755 00755 1777 2755 +t a+t =t +s u+s =rwx a=rwx +x a-w go-w,+t =X -s g-s +7000 =; do
        line="$mask $mode"
        for parent in plain shared; do
            mkdir -m "$mode" "$parent/dir"
            mkdir -p -m "$mode" "$parent/one/two/dir"
            line+=" $(stat -c %a "$parent/dir" "$parent/one" | paste -sd' ')"
            chmod u+rwx "$parent/one" "$parent/one/two"
            line+=" $(stat -c %a "$parent/one/two/dir")"
            rm -rf "$parent"/*
        done
        echo "$line"
    done
    mkdir -p without/mode/given
    stat -c %a without
    mkdir -p -m 700 plain
    stat -c %a plain
    rm -rf without
done
