mkdir x y
echo same > x/f
echo same > y/f
diff -s x y
diff -rs x y
echo "rc=$?"
