mkdir from into
echo new > from/foo
echo old > into/bar
mv from/foo into/FOO
cat into/FOO
echo again > from/bar
mv from/bar into
cat into/bar
ls from into | wc -l
