printf 'a\nb\nc\nd\ne\n' > f1
printf 'a\nB\nc\ne\nf\n' > f2
diff f1 f2
echo "rc=$?"
diff f1 f1
echo "rc=$?"
