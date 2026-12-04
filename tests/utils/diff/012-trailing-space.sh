printf 'a \nb\n' > x
printf 'a\nb\t\n' > y
diff x y
echo "rc=$?"
diff -Z x y
echo "rc=$?"
diff --ignore-trailing-space x y
echo "rc=$?"
