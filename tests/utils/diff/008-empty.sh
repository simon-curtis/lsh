: > empty
printf 'a\nb\n' > f
diff empty f
diff f empty
diff -u --label x --label y empty f
