# needs: symlinks
touch f
ln -s f l
ls -l l | cut -c1-10
ls -l l | sed 's/.* l -> /l -> /'
