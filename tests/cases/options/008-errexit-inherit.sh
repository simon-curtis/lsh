# inherit_errexit passes set -e into substitutions
set -e
shopt -s inherit_errexit
x=$(false; echo no) || echo "caught $?"
echo "[$x] $?"
echo "$(false; echo no)end"
y=$(false; echo no)
echo not-reached
