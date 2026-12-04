# backslash handling inside backticks
x=outer
echo `echo \$x`
echo `echo '\$x'`
echo "`echo "quoted  $x"`"
echo `echo \`echo nested\``
echo `echo a\\\\b`
