# case patterns, alternatives and the default
k() {
  case $1 in
    '') echo empty ;;
    -h|--help) echo help ;;
    -*) echo option ;;
    [0-9]*) echo number ;;
    ?) echo char ;;
    *.tar.gz|*.tgz) echo archive ;;
    *) echo other
  esac
}
for a in '' -h --help -x 12ab z x.tgz y.tar.gz word; do k "$a"; done
