# mkdir -p, rm -r -f and rmdir
mkdir -p a/b/c; echo $?
mkdir a 2>/dev/null; echo $?
mkdir -p a; echo $?
rmdir a 2>/dev/null; echo $?
rmdir a/b/c; ls a/b | wc -l | tr -d ' '
touch a/b/f
rm a 2>/dev/null; echo $?
rm -r a; [ -e a ] || echo removed
rm missing 2>/dev/null; echo $?
rm -f missing; echo $?
