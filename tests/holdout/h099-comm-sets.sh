# set operations on package lists with sort, comm and uniq
printf '%s\n' curl git jq make zlib git > wanted
printf '%s\n' bash curl make openssl > installed
sort -u wanted > w
sort -u installed > i
echo "missing: $(comm -23 w i | paste -sd' ' -)"
echo "extra: $(comm -13 w i | paste -sd' ' -)"
echo "present: $(comm -12 w i | paste -sd' ' -)"
echo "union: $(sort -u w i | paste -sd' ' -)"
echo "dups in wanted: $(sort wanted | uniq -d)"
comm w i | tr '\t' '.'
sort wanted | uniq -c | sed 's/^ *//' | sort -k1,1rn -k2
cat w i | sort | uniq -u | wc -l | tr -d ' '
install() {
    local pkg
    for pkg; do
        if grep -qx "$pkg" i; then
            echo "$pkg already installed"
        else
            echo "$pkg" >> i
            echo "installing $pkg"
        fi
    done
    sort -o i i
}
install $(comm -23 w i)
install curl
[ -z "$(comm -23 w i)" ] && echo "all satisfied"
tac i | nl -w2 -s'. '
