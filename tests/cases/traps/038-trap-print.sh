trap 'echo hup' HUP
trap 'echo "bye"' EXIT
trap ':' ERR
trap ':;' RETURN
trap 'echo term' TERM
trap
trap -p TERM HUP
trap -P HUP
{ trap -P; echo "$?"; trap -p NONE; echo "$?"; } 2>&1 | sed 's/.*trap: //'
hidden() { trap -p ERR RETURN; }
hidden
(trap -p TERM)
