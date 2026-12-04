# tee writes to files and stdout, -a appends
echo one | tee a b
echo two | tee -a a >/dev/null
cat a; cat b
echo three | tee >/dev/null c; cat c
