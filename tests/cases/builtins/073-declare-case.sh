declare -c word='heLLo wORLD'; echo "$word"
word+=' ABC'; echo "$word"; declare -p word
read word <<< 'qUUX'; echo "$word"
printf -v word %s zED; echo "$word"
for word in aBC; do echo "$word"; done
echo "${word@A} ${word@a}"
declare -c list=(foo BAR); list[4]=zED; echo "${list[@]}"
declare +c word; word=aB; echo "$word"
declare -u word; declare -c word; declare -p word
declare -lu word; declare -p word
declare -l +c word; declare -p word
declare -t traced=1; declare -p traced; echo "${traced@a}"
