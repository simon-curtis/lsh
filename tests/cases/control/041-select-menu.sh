# select reads its choice as read does, lays the menu out in columns and shows it again once REPLY is empty
choose() { select item in "$@"; do echo "$item [$REPLY]"; done 2>&1; echo "status $?"; }
printf '  2 \n\\1\n3\nword\n\n1\n' | choose one two
printf 1 | choose one
COLUMNS=40; choose {1..30} </dev/null
COLUMNS=60; choose alpha beta gamma delta epsilon zeta eta theta iota kappa lambda mu </dev/null
COLUMNS=5; choose one two </dev/null
select item in a b; do case $item in a) echo first; REPLY=;; b) echo second; break;; esac; done 2>&1 <<< $'1\n2'
f() { local REPLY; select item in a b; do echo "$item $REPLY"; return 3; done; }; f 2>/dev/null <<< 2; echo "$? [$REPLY]"
TMOUT=1; { sleep 2; echo 1; } | { select item in a; do echo "late $item"; done; } 2>/dev/null; echo "status $?"
trap 'echo debug' DEBUG; select item in a b; do echo "$item"; done 2>/dev/null <<< $'1\n2'
