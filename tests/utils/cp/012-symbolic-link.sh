# needs: symlinks
printf 'data\n' > f
cp -s "$PWD/f" soft
case $(readlink soft) in /*/f) echo absolute ;; esac
[ soft -ef f ] && echo same
cat soft
