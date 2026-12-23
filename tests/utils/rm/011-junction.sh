# A junction needs no right to create symbolic links, so this runs on every Windows account.
link() {
    if [[ $OSTYPE == windows ]]; then
        cmd //c "mklink /J ${2//\//\\} $1" > /dev/null
    else
        ln -s "$PWD/$1" "$2"
    fi
}
mkdir -p real empty tree/sub
echo x > real/kept
link real link
link empty void
link real tree/sub/inner
rmdir link 2>&1
rmdir void 2>&1
rmdir void/ 2>&1
rm link
link real link
rm link/ 2>&1
rm -d void
ls
rm -rv tree
ls real
mkdir tree
link real tree/inner
find tree -delete
ls
cat real/kept
