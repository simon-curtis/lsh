# classify words as palindromes and group anagrams
words=(Level stats listen Silent enlist google "A man, a plan, a canal: Panama" rat tar art cat)
normalise() {
    local s=${1,,}
    echo "${s//[^a-z]/}"
}
is_palindrome() {
    local s i j
    s=$(normalise "$1")
    for ((i=0, j=${#s}-1; i<j; i++, j--)); do
        [[ ${s:i:1} == "${s:j:1}" ]] || return 1
    done
}
signature() {
    local s
    s=$(normalise "$1")
    local i
    for ((i=0; i<${#s}; i++)); do echo "${s:i:1}"; done | sort | tr -d '\n'
}

declare -A groups
order=()
for w in "${words[@]}"; do
    if is_palindrome "$w"; then
        echo "palindrome: $w"
    fi
    sig=$(signature "$w")
    [[ -v groups[$sig] ]] || order+=("$sig")
    groups[$sig]+="${groups[$sig]:+,}$w"
done

for sig in "${order[@]}"; do
    [[ ${groups[$sig]} == *,* ]] && echo "$sig: ${groups[$sig]}"
done
echo "signatures: ${#order[@]}"
