# A junction needs no right to create symbolic links, so this runs on every Windows account.
link() {
    if [[ $OSTYPE == windows ]]; then
        cmd //c "mklink /J ${2//\//\\} $1" > /dev/null
    else
        ln -s "$PWD/$1" "$2"
    fi
}
mkdir real
echo x > real/file
link real link
shown() { [[ $2 == "$PWD/real" ]] && echo "$1 agrees" || echo "$1 gives $2"; }
shown readlink "$(readlink link)"
shown readlink-f "$(readlink -f link)"
shown realpath "$(realpath link)"
long=$(ls -l link)
shown ls "${long##* -> }"
shown find "$(find link -printf %l)"
find . -lname "$PWD/*"
[[ $(stat -c %N link) == *" -> "*"$PWD/real"* ]] && echo stat agrees
cp -a link copy
shown cp "$(readlink copy)"
mv link moved
shown mv "$(readlink moved)"
[ moved -ef real ] && echo same directory
[ moved/ -ef real ] && echo same directory with a slash
[ -L moved ] && echo link
[ -L moved/ ] || echo directory
readlink moved/
echo "rc=$?"
