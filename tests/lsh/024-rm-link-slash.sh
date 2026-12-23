# rm -r leaves a link named with a slash and what it leads to, where GNU rm empties the directory.
link() {
    if [[ $OSTYPE == windows ]]; then
        cmd //c "mklink /J ${2//\//\\} $1" > /dev/null
    else
        ln -s "$PWD/$1" "$2"
    fi
}
mkdir real
echo x > real/kept
link real link
for flags in -r -rf -rfv; do
    rm $flags link/ 2>&1
    echo "rc=$?"
done
ls
cat real/kept
