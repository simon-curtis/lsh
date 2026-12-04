printf '1\n2\n3\n4\n5\n6\n7\n8\n9\n' > a
printf '1\n2\n3\nx\n5\n6\n7\ny\n9\n' > b
diff -U0 --label a --label b a b
diff -U1 --label a --label b a b
diff -U2 --label a --label b a b
