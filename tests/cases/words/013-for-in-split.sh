# for-in splits expansions but not quoted words
list='alpha beta  gamma'
for i in $list "$list" lit; do echo "($i)"; done
empty=
for i in $empty; do echo never; done
echo done=$?
