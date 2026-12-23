# kill, alias, unalias, getopts, mapfile and test refuse arguments they cannot use, and an empty eval succeeds
report() { sed 's/^.*: line [0-9]*: //'; }
{
  kill; echo $?
  kill -s NOSUCH $$; echo $?
  kill -NOSUCH $$; echo $?
  kill -s; echo $?
  kill -TERM; echo $?
  kill -s 0 $$; echo $?
  alias 'a/b=1' 'a$=1' 'a"=2' good=1 '=x'; echo $?; alias
  unalias; echo $?
  getopts; echo $?
  getopts a 1x -a; echo "$? $OPTIND"
  readarray 1x <<< line; echo $?
  test 1 -eq one; echo $?
  test a = b c d; echo $?
} 2>&1 | report
false; eval; echo $?; false; eval '# comment'; echo $?; false; eval 'echo $?'
