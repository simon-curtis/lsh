seq 1 30 > s1
seq 1 30 | sed -e 's/^5$/X/' -e '/^20$/d' -e '$a\
new' > s2
diff -u --label a --label b s1 s2
diff -U1 --label a --label b s1 s2
diff -U 0 --label a --label b s1 s2
diff -u s1 s2 | sed 1,2d
