touch f 'sp ace' "q'uote"
chmod 644 f 'sp ace' "q'uote"
for options in -v -c -f -vf -cv -vc '--verbose --changes' '--changes --verbose' '-v --silent'; do
    for mode in 644 u+r a+r,u+w u=rw,go=r u=u go=u-w 444 444 a-w u+w; do
        echo "$options $mode:"
        chmod $options $mode f
        echo "rc=$?"
    done
done
chmod -v 644 f f 'sp ace' "q'uote"
chmod -v --reference=f 'sp ace'
mkdir d
touch d/a d/b
chmod 644 d/a d/b
chmod -Rv u+r d/a d/b
chmod -Rc u+r d/a d/b
