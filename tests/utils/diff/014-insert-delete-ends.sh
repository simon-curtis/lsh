printf 'b\nc\n' > a
printf 'a\nb\nc\nd\n' > b
diff a b
diff b a
diff -u --label a --label b a b
