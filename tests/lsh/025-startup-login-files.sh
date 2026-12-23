# a login shell reads ~/.lshrc without its profile, and not under --norc
echo 'echo from-profile' > .profile
echo 'echo from-bashrc' > .bashrc
echo 'echo from-lshrc' > .lshrc
for options in '--login' '--login --noprofile' '--login --norc' '--login --noprofile --norc'; do
    echo "== $options"
    echo 'echo hi' | "$BASH" $options -i 2> /dev/null
done
