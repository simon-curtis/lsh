echo text > foo
mv foo Foo && echo *
mv -v Foo fOO && echo *
mv -n fOO foo && echo *
mv -u foo FOO && echo *
mv -T FOO Foo && echo *
mv Foo ./foo && echo *
cat foo
rm foo
mkdir empty full
echo kept > full/file
mv empty Empty && echo *
mv full Full && echo *
mv -T Full FULL && echo *
mv FULL/ full && echo *
mv full Full/ && echo *
cat Full/file
mv -T Full Full/Under 2>/dev/null || echo refused
cat Full/file
