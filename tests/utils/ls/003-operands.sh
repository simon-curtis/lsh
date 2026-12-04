mkdir d1 d2
touch d1/x d2/y f g
ls f d1 g d2
ls d1 d2
ls -d d1 f
ls g nofile f
echo "rc=$?"
