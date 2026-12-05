uname | cut -d- -f1
uname -s | cut -d- -f1
uname -m
uname -o
uname -sm | sed 's/-[^ ]*//'
uname -a | wc -w
uname -x
echo "rc=$?"
