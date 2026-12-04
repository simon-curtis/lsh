# how set -e interacts with functions, conditions and lists
set -e
noisy_fail() {
    false
    echo "continued inside ${1}"
    return 0
}

if noisy_fail if; then echo "if: true branch"; fi
noisy_fail or || echo "not printed"
noisy_fail and && echo "and: ran"
while ! noisy_fail while-not; do :; done
! noisy_fail negated
echo "after negation $?"

(noisy_fail subshell) || true
x=$(false; echo "cmdsub keeps going")
echo "$x"
y=$(false) || echo "assignment status $?"
f() { local z=$(false); echo "local masks: $?"; }
f
false || false || echo "chain recovered"
false && echo no
echo "survived false &&"
g() { false && true; }
if g; then :; else echo "g returned $?"; fi
set +e
(set -e; noisy_fail standalone; echo "not reached")
echo "standalone status $?"
set -e
case x in x) false || echo "case ok" ;; esac
for i in 1 2; do
    ((i == 3)) && echo never
done
echo "loop done"
g
echo "should not appear"
