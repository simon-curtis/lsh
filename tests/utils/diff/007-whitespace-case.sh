printf 'Hello  World\n' > w1
printf 'hello world \n' > w2
printf 'helloworld\n' > w3
diff w1 w2
echo "rc=$?"
diff -i w1 w2
echo "rc=$?"
diff -bi w1 w2
echo "rc=$?"
diff -iw w1 w3
echo "rc=$?"
printf 'a\r\nb\r\n' > crlf
printf 'a\nb\n' > lf
diff --strip-trailing-cr crlf lf
echo "rc=$?"
