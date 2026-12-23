trap 'echo "in $?"; false' CHLD
(exit 3); echo "after $?"
/bin/false || echo "or $?"
word=$(exit 5); echo "substitution $?"
/bin/true | (exit 7)
echo "stages ${PIPESTATUS[*]}"
trap '/bin/true | /bin/false' CHLD
/bin/false | (exit 7)
echo "$? ${PIPESTATUS[*]}"
trap - CHLD
runs=0
( trap 'runs=$((runs+1)); echo "run $runs"; /bin/true; word=$(echo x); (exit 1); :' CHLD
/bin/true; echo a
echo b; echo c
/bin/true; echo d; echo e )
trap 'echo once; trap - CHLD' CHLD
/bin/true; /bin/true; echo removed
trap 'echo first; trap "echo second" CHLD' CHLD
/bin/true; /bin/true; echo changed
trap 'echo chld; break' CHLD
for item in 1 2; do echo $item; /bin/true; echo unreached; done; echo break
trap 'echo chld; continue' CHLD
for item in 1 2; do echo $item; /bin/true; echo unreached; done; echo continue
trap 'echo chld; return 6' CHLD
fn() { /bin/true; echo unreached; }
fn; echo "return $?"
