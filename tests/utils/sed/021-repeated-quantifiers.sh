# each repeat applies to everything before it
echo aaaaa | sed -E 's/a{2}{2}/X/'
echo aaaaa | sed 's/a\{2\}\{2\}/X/'
echo aaab | sed -E 's/a+?b/X/'
echo xababab | sed -E 's/(ab)+?$/X/'
echo ab-abab | sed -E 's/(ab){2}*$/X/'
echo aaab | grep -oE 'a?+b'
