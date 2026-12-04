printf 'one\ntwo\nthree\n' > f
sed '2a after' f
sed '2i\before' f
sed '2c\changed' f
sed '1,2c\gone' f
sed '$a\
last line' f
sed 'a\  indented' f | head -n 2
sed -e '1i\' -e 'top' f
sed '/two/{i\
x
a y
}' f
