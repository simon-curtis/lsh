exec 2>&1
touch f
chmod 644 f
for options in -v -c -f -vf -Rv -Rc -Rfv; do
    echo "$options:"
    chmod $options 644 nofile f ''
    echo "rc=$?"
done
chmod -v 644
echo "rc=$?"
chmod -v
echo "rc=$?"
chmod -v 888 f
echo "rc=$?"
chmod -v u+rwg f
chmod -v u+7 f
chmod -v u+w, f
chmod -v --reference=nofile f
chmod --reference=f
chmod --reference=f -w f
echo "rc=$?"
