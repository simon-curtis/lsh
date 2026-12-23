declare -i number
read number <<< 2+3
echo "$? $number"
read before number after <<< '1+1 2*3 1+1'
echo "$before $number $after"
read number <<< ''
echo "$number"
read number < /dev/null
echo "$? $number"
declare -ai sums
read -a sums <<< '1+1 2+2'
declare -p sums
read 'sums[3]' <<< 3+3
declare -p sums
declare -Ai totals
read 'totals[all]' <<< 4+4
echo "${totals[all]}"
declare -u upper
read upper lower <<< 'one two'
echo "$upper $lower"
read -a upper <<< 'one two'
declare -p upper
declare -l small
read small <<< 'ONE Two'
echo "$small"
f() { local -i number; read number <<< 3*3; echo "$number"; }
f
echo "$number"
read number 2>/dev/null <<< 1+; echo skipped
echo "$? $number"
read -a sums 2>/dev/null <<< '7 1+ 8'
echo "$?"
declare -p sums
(read number <<< 1/0; echo skipped) 2>&1 | sed 's/^.*\.sh: //'
(read -a sums <<< 1+; echo skipped) 2>&1 | sed 's/^.*\.sh: //'
printf -v number %s 4+5
echo "$number"
printf -v number %s 4+ 2>/dev/null
echo "$? $number"
position=2 key='a b'
unset sums
read 'sums[$position]' 'sums[position+1]' <<< '1 2'
declare -p sums
declare -A named
read 'named[$key]' 'named["c d"]' <<< '1 2'
echo "${named[a b]} ${named[c d]}"
