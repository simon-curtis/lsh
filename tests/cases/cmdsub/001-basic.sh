# both substitution forms capture stdout
a=$(echo one)
b=`echo two`
echo "$a $b $(echo three)"
echo "$(printf %s four)`printf %s five`"
