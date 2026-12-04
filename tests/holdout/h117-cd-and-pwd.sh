# directory navigation with relative paths and OLDPWD
root=$PWD
rel() { echo "${PWD#"$root"}" | sed 's|^$|/|'; }
mkdir -p a/b/c d
cd a/b/c || exit; rel
cd ..; rel
cd ../..; rel
cd a; cd - >/dev/null; rel
cd "$root/d" && rel
echo "old=${OLDPWD#"$root"}"
cd; rel
cd ~/a/b; rel
cd ./c/../c; rel
cd /nonexistent-dir 2>/dev/null || echo "cd failed $?"
rel
(cd "$root/d"; rel)
rel
pushd "$root" >/dev/null; rel
pushd d >/dev/null; rel
popd >/dev/null; rel
popd >/dev/null; rel
CDPATH=
for dir in "$root"/*/; do
    dir=${dir%/}
    (cd "$dir" && echo "${dir##*/}: $(find . -type d | sort | paste -sd' ' -)")
done
cd "$root"
mkdir 'my dir' && cd 'my dir' && rel && basename "$PWD"
cd "$root" && rmdir 'my dir' && echo removed
