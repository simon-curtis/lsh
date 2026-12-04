printf 'x\nx\nx\n' > x3
printf 'x\nx\nx\nx\n' > x4
diff x3 x4
diff x4 x3
printf 'a\nb\na\nb\n' > ab
printf 'a\nb\n' > ab2
diff ab ab2
diff ab2 ab
printf 'x\ny\nx\ny\nx\n' > q1
printf 'x\nx\n' > q2
diff q1 q2
diff q2 q1
