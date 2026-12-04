printf 'a\n' > f1
printf 'b\n' > f2
diff -q f1 f2
echo "rc=$?"
diff -q f1 f1
echo "rc=$?"
diff -s f1 f1
diff --brief f1 f2
