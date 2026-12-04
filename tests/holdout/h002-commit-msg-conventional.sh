# commit-msg hook: validate conventional commit subjects with regex
shopt -s extglob
validate() {
    local file=$1 subject
    IFS= read -r subject < "$file"
    local re='^(feat|fix|docs|chore|refactor)(\(([a-z0-9,-]+)\))?(!)?: (.+)$'
    if [[ $subject =~ $re ]]; then
        local type=${BASH_REMATCH[1]} scope=${BASH_REMATCH[3]:-none}
        local bang=${BASH_REMATCH[4]} desc=${BASH_REMATCH[5]}
        if (( ${#subject} > 50 )); then
            echo "too long (${#subject}): $subject"
            return 2
        fi
        echo "ok type=$type scope=$scope breaking=${bang:+yes} desc=<$desc>"
    elif [[ $subject == @(Merge|Revert)\ * ]]; then
        echo "passthrough: $subject"
    else
        echo "bad: '$subject'"
        return 1
    fi
}

printf 'feat(parser): add heredocs\n\nbody\n' > m1
printf 'fix!: crash on empty input\n' > m2
printf 'Merge branch main into dev\n' > m3
printf 'updated stuff\n' > m4
printf 'docs(a,b): %s\n' "$(printf 'x%.0s' {1..60})" > m5
printf 'chore(): empty scope\n' > m6
rc=0
for f in m{1..6}; do
    validate "$f"
    s=$?
    echo "$f -> $s"
    (( s > rc )) && rc=$s
done
exit "$rc"
