trap 'echo "before $LINENO, $?"' DEBUG
echo one
false

value=$(echo two)
echo "$value" | cat
for item in 1 2; do
    echo "$item"
done
for ((count = 0; count < 1; count++)); do :; done
case x in
    x) echo case ;;
esac
((1)) && [[ x ]]
if true; then echo if; fi
(echo sub)
work() {
    echo work
}
work
set -T
work
(echo sub)
set +T
printf 'echo sourced\n' > part
. ./part
eval 'echo eval'
trap - DEBUG

shopt -s extdebug
steps=0
trap '((++steps != 1))' DEBUG
echo skipped
echo run
trap - DEBUG
early() {
    local steps=0
    trap '((++steps != 2)) || (exit 2)' DEBUG
    echo early
    echo unreached
}
early
echo "after"
