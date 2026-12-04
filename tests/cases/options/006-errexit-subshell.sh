# a failing subshell ends a set -e script
set -e
( false; echo no ) || echo "sub in list keeps going: $?"
( false; echo no2 )
echo not-reached
