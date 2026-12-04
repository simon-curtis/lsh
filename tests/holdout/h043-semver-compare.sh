# compare and sort semantic versions in pure shell
semver_cmp() {
    local a=${1#v} b=${2#v} pa= pb= i
    a=${a%%+*} b=${b%%+*}
    [[ $a == *-* ]] && pa=${a#*-} a=${a%%-*}
    [[ $b == *-* ]] && pb=${b#*-} b=${b%%-*}
    local IFS=.
    local -a x=($a) y=($b)
    for i in 0 1 2; do
        local n=${x[i]:-0} m=${y[i]:-0}
        (( 10#$n > 10#$m )) && return 1
        (( 10#$n < 10#$m )) && return 2
    done
    [[ $pa == "$pb" ]] && return 0
    [[ -z $pa ]] && return 1
    [[ -z $pb ]] && return 2
    [[ $pa > $pb ]] && return 1
    return 2
}

op() {
    semver_cmp "$1" "$2"
    case $? in 0) echo '=' ;; 1) echo '>' ;; 2) echo '<' ;; esac
}

while read -r l r; do
    echo "$l $(op "$l" "$r") $r"
done <<'EOF'
1.2.3 1.2.4
v2.0.0 1.99.99
1.10.0 1.9.0
1.0 1.0.0
1.0.0-alpha 1.0.0
1.0.0-beta 1.0.0-alpha
3.1.4+build7 3.1.4+build9
0.08.1 0.7.9
EOF

versions=(1.4.0 0.9.1 1.10.2 1.4.0-rc1 1.2.0 10.0.0 2.0.0)
for ((i = 1; i < ${#versions[@]}; i++)); do
    v=${versions[i]}
    for ((j = i - 1; j >= 0; j--)); do
        semver_cmp "${versions[j]}" "$v"
        (( $? == 1 )) || break
        versions[j+1]=${versions[j]}
    done
    versions[j+1]=$v
done
echo "${versions[*]}"
echo "latest=${versions[-1]} oldest=${versions[0]}"
