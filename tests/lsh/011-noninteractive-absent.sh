# the interactive builtins are ordinary names to a shell that is not interactive; PATH is /usr/bin so Windows' label.exe stays out of reach
PATH=/usr/bin "$BASH" -c 'type path label unlabel handoff unhandoff 2>&1 | sed "s/^[^:]*: //"'
PATH=/usr/bin "$BASH" -c 'command -v path label unlabel handoff unhandoff; echo "status=$?"'
PATH=/usr/bin "$BASH" -c 'builtin path 2>&1 | sed "s/^[^:]*: //"; label x /y 2>/dev/null; echo "status=$?"'
PATH=/usr/bin "$BASH" -c 'enable -a | grep -c "^enable \(path\|label\|unlabel\|handoff\|unhandoff\)$"'
PATH=/usr/bin "$BASH" -c 'help path 2>&1 | sed "s/^[^:]*: //" | head -n 1'
