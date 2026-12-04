# command substitutions do not inherit set -e, an assignment's failure does
set -e
x=$(false; echo survived)
echo "$x"
echo "$(false)arg-ok"
y=$(exit 3)
echo not-reached
