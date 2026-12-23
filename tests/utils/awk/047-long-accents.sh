export LC_ALL=C.UTF-8
awk 'BEGIN{s=sprintf("%100000s","é"); for(i=1;i<=length(s);i++) n+=(substr(s,i,1)==" "); print n, i}'
cat > steps.awk <<'A'
function text(seed, out, step) {
    for (step = 0; step < 700; step++) out = out substr("aé€😀b", (step * seed + int(step / 7)) % 5 + 1, 1)
    return out
}
function sum(content, value, step) {
    value = 0
    for (step = length(content); step > 0; step--) value = (value * 7 + index("aé€😀b", substr(content, step, 1))) % 1000003
    return value
}
BEGIN {
    for (k = 1; k <= 12; k++) { texts[k] = text(k); print k, length(texts[k]), sum(texts[k]) }
    for (i = 250; i <= 700; i += 90)
        for (k = 1; k <= 12; k++) line = line substr(texts[k], i, 2) (substr(texts[k], i) == substr(texts[k], i, 1000))
    print line
    one = texts[1]; two = texts[3]
    print length(substr(one, 300, 280)), substr(one, 699, 5), "[" substr(one, 701) "]", "[" substr(one, 900, 3) "]", substr(one, -1, 4)
    one = one "Z" texts[2] "Zé€"; two = two "Z"
    print index(one, "Z"), index(two, "Z"), index(one, "Zé€"), index(one, "Q"), length(one), length(two)
    print match(one, /Z.*Z(é)/, part), RSTART, RLENGTH, part[1, "start"], part[1, "length"]
    print match(two, /Z$/), RSTART, RLENGTH
}
A
awk -f steps.awk
