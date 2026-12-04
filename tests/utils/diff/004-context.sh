seq 1 30 > s1
seq 1 30 | sed -e 's/^5$/X/' -e '/^20$/d' -e '$a\
new' > s2
diff -c --label a --label b s1 s2
diff -C1 --label a --label b s1 s2
: > empty
diff -c --label a --label b empty s1 | head -5
