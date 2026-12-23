# needs: symlinks
printf 'a\n' > a
printf 'b\n' > b
ln -sf a a
echo "rc=$?"
cat a
ln -sb a b
echo "rc=$?"
readlink b
cat b~
printf 'n\n' | ln -si other b
echo " rc=$?"
readlink b
ln -sf other b
readlink b
ls
