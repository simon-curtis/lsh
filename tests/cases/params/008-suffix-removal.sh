# % removes the shortest suffix and %% the longest
f=dir.d/name.tar.gz
echo "${f%.*}"
echo "${f%%.*}"
echo "${f%/*}"
echo "${f%%nomatch}"
echo "[${f%%*}]" "[${f%?}]"
t='trail///'
echo "${t%%/*}" "${t%/}"
