# needs: file-modes
mkfifo pipe
umask 022
echo through > pipe &
for mask in 000 022 077 027 777 137; do
    (
        umask "$mask"
        for number in {1..60}; do
            : > "file-$mask-$number"
            mkdir "dir-$mask-$number"
            [ $((number % 20)) = 0 ] && /usr/bin/touch "program-$mask-$number"
        done
        : > "done-$mask"
    ) &
    jobs[${#jobs[@]}]=$!
done
wait "${jobs[@]}"
cat pipe
stat -c '%n %a' file-* dir-* program-* > modes
sed -i 's/-[0-9]* / /' modes
sort -o modes modes
uniq -c modes
umask
