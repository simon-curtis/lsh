mkdir -p a/sub b
echo x > a/sub/f
diff -r a b
echo "rc=$?"
diff -rN a b
echo "rc=$?"
