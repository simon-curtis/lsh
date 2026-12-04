# # removes the shortest prefix and ## the longest
p=/opt/local/lib/x.tar.gz
echo "${p#*/}"
echo "${p##*/}"
echo "${p#*.}"
echo "${p##*.}"
echo "${p#nomatch}"
echo "[${p##*}]" "[${p#?}]"
