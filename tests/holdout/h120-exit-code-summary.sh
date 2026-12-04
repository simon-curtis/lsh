# a runner that collects exit codes from steps and picks the worst
declare -A codes
steps=(lint test package publish)
lint()    { return 0; }
test_()   { printf 'a\nb\n' | grep -q c; }
package() ( cd /nonexistent 2>/dev/null || exit 9 )
publish() ( exit 130 )

worst=0
for s in "${steps[@]}"; do
    fn=$s
    [[ $s == test ]] && fn=test_
    "$fn"
    codes[$s]=$?
    (( codes[$s] > worst )) && worst=${codes[$s]}
done
for s in "${steps[@]}"; do
    case ${codes[$s]} in
        0) label=ok ;;
        1) label=failed ;;
        12[6-7]) label=notfound ;;
        1[3-9][0-9]) label=signal ;;
        *) label=error ;;
    esac
    printf '%-8s %3d %s\n' "$s" "${codes[$s]}" "$label"
done
(exit 258); echo "wraps: $?"
( exit 5 ) && echo no || ( exit 6 ) || echo "chain $?"
true && false || echo "fallback $?"
! (exit 3); echo "negated $?"
{ false; true; }; echo "group $?"
if (exit 2); then :; elif (exit 3); then :; else echo "else sees $?"; fi
x=$(exit 8) y=$(exit 0); echo "last assignment $?"
echo $(exit 8); echo "echo status $?"
echo "worst=$worst"
exit "$worst"
