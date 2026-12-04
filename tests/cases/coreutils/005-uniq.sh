# uniq -c -d -u
printf 'a\na\nb\nc\nc\nc\na\n' > f
uniq f; echo --
uniq -c f | tr -s ' '; echo --
uniq -d f; echo --
uniq -u f
