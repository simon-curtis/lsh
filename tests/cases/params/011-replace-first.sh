# ${x/pat/rep} replaces the first longest match
x='one two one two'
echo "${x/one/1}"
echo "${x/t*o/X}"
echo "${x/zz/1}"
echo "[${x/one}]"
echo "[${x/one/}]"
