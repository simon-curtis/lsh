# needs: file-modes
exec 2>&1
umask 022
mkdir shared
chmod 2777 shared
for mode in 640 755 6755 1666; do
    echo text > "file$mode"
    chmod "$mode" "file$mode"
done
for mode in 755 500 2775 1777; do
    mkdir -p "tree$mode/sub"
    echo text > "tree$mode/file"
    chmod "$mode" "tree$mode/sub" "tree$mode"
done
for mask in 000 022 077 777; do
    umask "$mask"
    for source in file640 file755 file6755 file1666 tree755 tree500 tree2775 tree1777; do
        cp -r "$source" copy
        cp -r "$source" shared/copy
        cp -a "$source" exact
        : > existing
        chmod 664 existing
        [ -f "$source" ] && cp "$source" existing
        echo "$mask $source" $(stat -c %a copy shared/copy exact existing)
        chmod -R u+rwx copy shared/copy exact
        rm -rf copy shared/copy exact existing
    done
done
chmod -R u+rwx tree*
