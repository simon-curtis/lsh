# lines before a syntax error run, then the script stops with status 2
echo before
exec 2>/dev/null
echo also
fi
echo after
