mkdir -p d/e
touch d/f d/.h
touch -d @1000 d/old
printf '%99999s' x > d/big
ln -s f d/l
chmod +x d/f
touch -d @2000 d/f
touch -d @3000 d/big
touch -h -d @4000 d/l
touch -d @5000 d/e
ls -F d
ls -p d
ls -r d
ls -d d
ls -A d
ls -R d
ls -t d | head -n 1
ls -S d | head -n 1
ls -tr d | head -n 1
