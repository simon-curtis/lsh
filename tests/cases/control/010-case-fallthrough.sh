# ;& falls through and ;;& tests the next patterns
f() {
  case $1 in
    a) echo A ;&
    b) echo B ;;
    c) echo C ;;&
    ?) echo single ;;&
    zz) echo zz ;;
    *) echo any ;;
  esac
}
for v in a b c d zz; do echo "== $v"; f $v; done
