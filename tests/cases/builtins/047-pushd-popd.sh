# pushd popd and dirs
mkdir -p one two
pushd one
pushd ../two
dirs
echo "${PWD##*/}"
popd
popd
popd 2>/dev/null; echo $?
dirs
