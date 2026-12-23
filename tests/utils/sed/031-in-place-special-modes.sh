# needs: file-modes
for mode in 2640 4755 6755 1644; do
    printf 'one\n' > "file$mode"
    chmod "$mode" "file$mode"
    sed -i 's/one/two/' "file$mode"
    stat -c '%n %a' "file$mode"
done
