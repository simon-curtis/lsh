# a command's redirection is undone afterwards
echo a > f
echo b
{ echo c; } > f
echo d
cat f
