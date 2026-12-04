# LINENO is the current line of the script
echo $LINENO
echo $LINENO
f() {
  echo $LINENO
}
f
for i in 1; do
  echo $LINENO
done
