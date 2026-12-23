# needs: symlinks
# The copy of a junction is a symbolic link.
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
cp -a link copy
[[ $(readlink copy) == "$PWD/real" ]] && echo same target
[ -L copy ] && cat copy/file
