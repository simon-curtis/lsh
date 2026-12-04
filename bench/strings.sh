# parameter expansion, arrays and case over many short strings
words=()
for ((i = 0; i < 20000; i++)); do
  s="item-$i-value"
  s=${s//-/_}
  case $s in
    *_1*) words+=("${s^^}") ;;
    *) words+=("${s%_value}") ;;
  esac
done
echo "${#words[@]} ${words[100]} ${words[19999]}"
