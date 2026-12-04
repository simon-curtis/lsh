printf 'a\nb\nc' > f1
printf 'a\nb\nc\n' > f2
diff f1 f2
diff f2 f1
diff -u --label a --label b f1 f2
printf 'a\nb\nd' > f3
diff f1 f3
