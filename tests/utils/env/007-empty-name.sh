exec 2>&1
export LC_ALL=C
env -C '' pwd
echo "rc=$?"
env --chdir= pwd
echo "rc=$?"
