for option in -a -d --preserve=links; do
    printf 'new\n' > new
    printf 'old\n' > first
    ln first second
    cp $option new first
    echo "$option rc=$?"
    cat first second
    rm first second
done
printf 'old\n' > first
ln first second
cp new first
cat first second
cp -a first second
echo "rc=$?"
cp first second
echo "rc=$?"
[ first -ef second ] && echo joined
mkdir into
cp -a first second new into
[ into/first -ef into/second ] && echo joined
[ into/first -ef first ] || echo apart
