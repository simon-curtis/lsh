# syntax errors name the line and quote it, and an unexpected end names the open command
report() { sed 's/^.*\.sh: //'; }
eval 'echo )' 2>&1 | report
eval 'x=1
echo ) ; y' 2>&1 | report
eval 'if true; then' 2>&1 | report
eval 'while true; do
  case a in' 2>&1 | report
eval 'echo "abc' 2>&1 | report
eval "echo 'abc" 2>&1 | report
eval 'a=(1 2' 2>&1 | report
eval 'echo >' 2>&1 | report
eval 'f() { echo' 2>&1 | report
eval 'x=$(echo' 2>&1 | report
eval 'for x in; do; done' 2>&1 | report
eval 'case ; esac' 2>&1 | report
eval 'echo a |' 2>&1 | report
( trap 'echo )' EXIT ) 2>&1 | report
