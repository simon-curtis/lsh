# set -n reads commands without running them
echo before
set -n
echo not-run
false
