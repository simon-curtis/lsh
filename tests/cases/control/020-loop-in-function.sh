# return leaves a loop and its function
find_first() {
  for w in "$@"; do
    case $w in *.c) echo "$w"; return 0;; esac
  done
  return 1
}
find_first a.h b.c c.c; echo $?
find_first a.h; echo $?
