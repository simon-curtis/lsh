mkdir -p d1/sub d2/sub d1/only1
echo a > d1/f
echo b > d2/f
echo s > d1/sub/s
echo t > d2/sub/s
echo n > d2/new
echo same > d1/same
echo same > d2/same
diff d1 d2
echo "rc=$?"
diff -r d1 d2
diff -qr d1 d2
diff -ru d1 d2 | grep -v '^[-+][-+][-+] '
diff -rN d1 d2 | head -6
diff d1/f d2
