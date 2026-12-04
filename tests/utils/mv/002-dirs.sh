mkdir -p a/x b
touch a/x/f
mv a b
find b | sort
mkdir c
touch c/file
mv b/a/x/f c
ls c
touch g
mv -n g c/file
ls
mv -v g h
