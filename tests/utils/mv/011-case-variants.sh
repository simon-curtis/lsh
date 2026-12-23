# needs: case-names
echo lower > foo
echo upper > Foo
mv -n foo Foo
cat foo Foo
mkdir dir Dir
touch dir/one Dir/two
mv dir Dir
echo * Dir/*
mv foo Foo
echo *
cat Foo
