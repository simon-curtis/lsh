# nested loops with break and continue levels
for i in 1 2 3 4; do
    for j in a b c; do
        [ $j = b ] && continue
        [ $i = 2 ] && continue 2
        [ $i = 3 ] && [ $j = c ] && break 2
        printf '%s%s ' $i $j
    done
done
echo
n=0
until (( n >= 20 )); do
    ((n++))
    (( n % 2 )) && continue
    case $n in
        10) break ;;
        4) continue ;;
    esac
    printf '%d ' $n
done
echo "| n=$n"
found=
for d in x y z; do
    case $d in
        y) found=$d; break ;;
    esac
done
echo "found=$found loop var=$d"
c=0
while true; do
    while true; do
        ((++c))
        ((c % 3 == 0)) && break
    done
    ((c >= 9)) && break
done
echo "c=$c"
select_first() {
    local x
    for x; do
        [[ $x == *.sh ]] && { echo "$x"; return 0; }
    done
    return 1
}
select_first a.txt b.sh c.sh
select_first a b || echo none
for empty in; do echo never; done
echo "status=$?"
while false; do :; done; echo "while status=$?"
for i in {1..3}; do echo -n "$i,"; done; echo
