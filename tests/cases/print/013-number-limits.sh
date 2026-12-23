# numbers at and past 64 bits in brace ranges, field widths and counts
N=9223372036854775807 B=99999999999999999999
while IFS= read -r line; do
    echo "> $line"
    eval "$line" 2>&1 | sed 's/^.*: line [0-9]*: //'
done << 'LIST'
echo {1..3..9223372036854775807}
echo {9223372036854775807..9223372036854775807}
echo {9223372036854775805..9223372036854775807}
echo {-9223372036854775808..-9223372036854775806}
echo {9223372036854775807..3..9223372036854775807}
echo {5..1..-2}
printf '%(%Y)T\n' $N
printf '%99999999999999999999d|\n' 1
printf '%.4294967297f|\n' 1
printf '%*d|\n' $B 1
printf '%*d|%.*s\n' -5 1 2 abc
mapfile -O $N a <<<b; echo ${!a[@]}
SHLVL=998 "$BASH" -c 'echo $SHLVL; :'
SHLVL=-5 "$BASH" -c 'echo $SHLVL; :'
LIST
