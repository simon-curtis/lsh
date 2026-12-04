help -s cd
help -d echo printf
help no_such_topic 2>/dev/null; echo "status $?"
enable -n echo
type -t echo
enable -n
enable echo
type -t echo
enable test_missing 2>&1 | sed 's/^.*\.sh: //'; echo "status ${PIPESTATUS[0]}"
fg 2>&1 | sed 's/^.*\.sh: //'; echo "status ${PIPESTATUS[0]}"
logout 2>&1 | sed 's/^.*\.sh: //'; echo "status ${PIPESTATUS[0]}"
