# quoted pattern characters are literal, expanded ones are active
p='a*'
for s in abc 'a*' 'a b'; do
  case $s in
    "$p") echo "$s quoted" ;;
    $p) echo "$s glob" ;;
    "a b") echo "$s space" ;;
  esac
done
case '?' in \?) echo literal-q;; esac
case x in "*") echo no;; (x) echo paren;; esac
