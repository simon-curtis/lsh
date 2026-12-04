# an unclosed bracket is literal
touch '[a' a
echo [a
echo "[" ]
[ -e [a ] && echo exists
