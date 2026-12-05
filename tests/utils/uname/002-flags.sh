uname -n | grep -c .
uname -r | grep -c .
uname -v | grep -c .
uname -p
uname -i
uname -snrvm | wc -w
uname --kernel-name --machine | sed 's/-[^ ]*//'
uname a
echo "rc=$?"
