# failing builtins and redirections end a set -e script
set -e
exec 2>/dev/null
echo a
cat < missing
echo not-reached
