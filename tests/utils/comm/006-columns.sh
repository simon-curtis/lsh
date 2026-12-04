printf 'a\nb\nc\n' > x
printf 'b\nc\nd\n' > y
comm -123 x y
echo "rc=$?"
comm -13 x y
comm -2 --output-delimiter='>>' x y
