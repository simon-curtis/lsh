# sourcing a missing file fails, PATH is searched for a bare name
( . ./nope.sh ) 2>/dev/null; echo $?
mkdir bin; echo 'echo from-path' > bin/helper.sh
PATH="$PWD/bin:$PATH"
. helper.sh
echo 'exit 8' > quit.sh
. ./quit.sh
echo no
