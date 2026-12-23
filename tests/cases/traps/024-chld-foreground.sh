trap 'echo chld' CHLD
/bin/true; echo program
/bin/sh -c 'exit 3'; echo "status $?"
(exit 4); echo "subshell $?"
(echo one; (exit 1); /bin/true); echo "nested subshells"
word=$(echo hi); echo "substitution $word"
echo $(echo a) $(echo b); echo "two substitutions"
echo $(echo $(echo deep)); echo "nested substitution"
echo a | cat; echo "two stages"
echo a | cat | (cat) | { cat; }; echo "four stages"
sleep 0; cat /dev/null; mkdir -p .; echo "utilities"
command cat /dev/null; echo command
echo word | xargs echo; echo xargs
nosuchprogram 2> /dev/null; echo "missing $?"
/nosuch/program 2> /dev/null; echo "missing path $?"
echo word; true; : ; [ a = a ]; echo builtins
fn() { echo "in $1"; /bin/true; echo "end $1"; }
fn call; echo function
fn $(echo argument); echo "function with a substitution"
/bin/true && echo and
/bin/false || echo or
! /bin/true; echo "not $?"
if /bin/false; then :; elif /bin/true; then echo elif; fi
count=0
until [ $count = 2 ]; do count=$(expr $count + 1); done; echo "until $count"
for item in $(echo x y); do echo $item; done
case $(echo z) in z) echo case;; esac
[[ $(echo z) == z ]] && echo test
eval '/bin/true; echo eval'; echo done
