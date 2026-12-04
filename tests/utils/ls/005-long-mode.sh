touch f
chmod 750 f
mkdir d
chmod 711 d
ls -l f | cut -c1-10
ls -ld d | cut -c1-10
ln -s f l
ls -l l | sed 's/.* l -> /l -> /'
