# a hash only starts a comment at the start of a word
echo a#b # trailing
echo 'q # no' "d # no" \# yes
x=#notcomment
echo "[$x]" ${#x}
echo end;#comment
