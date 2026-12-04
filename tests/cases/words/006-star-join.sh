# "$*" joins with the first character of IFS
set -- a 'b c' d
echo "$*"
IFS=-; echo "$*"
IFS=:,; echo "$*"
IFS=; echo "$*"
