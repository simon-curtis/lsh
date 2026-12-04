# == and != in [[ ]] match patterns unless quoted
f=report.txt
[[ $f == *.txt ]] && echo glob
[[ $f == "*.txt" ]] || echo quoted-literal
[[ $f != *.log ]] && echo ne
p='rep*'
[[ $f == $p ]] && echo var-pattern
[[ $f == "$p" ]] || echo var-literal
[[ $f = r?port.[a-z]* ]] && echo classes
[[ 'a*' == a\* ]] && echo escaped
