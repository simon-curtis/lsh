exec 2>&1
export LC_ALL=C
echo one | xargs -a '' echo two 2> /dev/null
echo "rc=$?"
