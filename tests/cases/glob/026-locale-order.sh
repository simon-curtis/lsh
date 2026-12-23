# needs: case-names
dir=${TMPDIR:-/tmp}/lsh-collate-$$
mkdir -p "$dir" && cd "$dir" || exit 1
touch -- a a.sh b _x A-b a_b ab aB Ab 'a b' e f1 f10 f2 z '#x' -y résumé resume
export LC_ALL=en_US.UTF-8
echo *
printf '%s\n' * | sort | tr '\n' ' '; echo
ls | tr '\n' ' '; echo
[[ a < B ]] && echo "a before B"
[[ résumé > resume ]] && echo "accent after"
LC_ALL=C; echo *
[[ a < B ]] || echo "B before a in C"
cd / && rm -rf "$dir"
