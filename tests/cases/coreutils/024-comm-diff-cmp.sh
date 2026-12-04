# comm, diff -q and cmp -s
printf 'a\nb\nc\n' > x; printf 'b\nc\nd\n' > y
comm -12 x y; echo --
comm -23 x y; echo --
comm -13 x y
diff -q x y >/dev/null; echo $?
diff -q x x; echo $?
cmp -s x y; echo $?
cp x z; cmp -s x z && echo same
