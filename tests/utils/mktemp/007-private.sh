# needs: file-modes
umask 022
stat -c %a "$(mktemp foo.XXXX)"
stat -c %a "$(mktemp -d -p .)"
