# pre-commit hook: detect unresolved merge conflict markers
printf 'one\n<<<<<<< HEAD\ntwo\n=======\nthree\n>>>>>>> other\nfour\n' > conflicted.txt
printf 'Heading\n=======\ntext\n' > heading.rst
printf 'clean\n' > clean.txt

scan() {
    local file=$1 line n=0 state=outside blocks=0
    while IFS= read -r line || [ -n "$line" ]; do
        n=$((n+1))
        case "$state:$line" in
            outside:'<<<<<<< '*)
                state=ours; start=$n ;;
            ours:'=======')
                state=theirs ;;
            theirs:'>>>>>>> '*)
                state=outside
                blocks=$((blocks+1))
                echo "  conflict at lines $start-$n (${line#* })" ;;
        esac
    done < "$file"
    [ $state = outside ] || echo "  unterminated block"
    return $blocks
}

bad=0
for f in *.txt *.rst; do
    echo "$f:"
    if scan "$f"; then
        echo "  clean"
    else
        echo "  $? block(s)"
        bad=$((bad+1))
    fi
done
echo "files with conflicts: $bad"
test $bad -eq 0
