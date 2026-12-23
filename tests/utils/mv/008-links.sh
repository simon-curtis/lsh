# needs: symlinks
fresh() {
    rm -rf area
    mkdir area
    cd area
    mkdir real empty
    echo x > file
    ln -s real link
    ln -s empty void
    ln -s file plain
}
try() {
    (fresh; mv "$@" 2>&1; echo "$* rc=$?"; ls; [ -L new ] && readlink new; [ -L file ] && readlink file; [ -L void ] && readlink void)
}
try link new
try link/ new
try file void
try -T file void
try -T link void
try -T link file
try -T void/ empty
try -T empty void
try -T real empty
try file new/
rm -r area
