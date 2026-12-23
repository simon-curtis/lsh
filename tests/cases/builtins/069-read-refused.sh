{
readonly fixed=1
read fixed <<< x
echo "$? $fixed"
read first fixed last <<< 'x y z'
echo "$? $first $fixed [$last]"
read first fixed <<< 'x y'
echo "$?"
readonly -a kept=(1 2)
read -a kept <<< 'x y'
echo "$? ${kept[*]}"
declare -A named=([key]=value)
read -a named <<< 'x y'
echo "$? ${named[key]}"
read -a 1bad <<< x
echo "$?"
{ read 1bad; read line; echo "$line"; } <<< $'one\ntwo'
{ read first 1bad; read line; echo "$first $line"; } <<< $'one\ntwo'
read 'list[]' <<< x
echo "$?"
read 'none[-1]' other <<< 'x y'
echo "$?"
for value in abc -1 '' 1.5 0x3 2147483648; do
    read -n "$value" line <<< x
    echo "$?"
    read -u "$value" line <<< x
    echo "$?"
done
for value in abc -1 -0.5 ' 1' 1e1 1.5.5 1.x; do
    read -t "$value" line <<< x
    echo "$?"
done
for value in +1 1. .5 1.2345678 99999999999999999999; do
    read -t "$value" line <<< "$value"
    echo "$? $line"
done
read -u 9 line
echo "$?"
line=old
read line <&-
echo "$? $line"
read -n 0 line <&-
echo "$? [$line]"
read -i text -E line <<< x
echo "$? $line"
read -d '\' line <<< 'a\b\c'
echo "$? $line"
read -r -d '\' line <<< 'a\b'
echo "$? $line"
} 2>&1 | sed 's/^.*\.sh: //'
