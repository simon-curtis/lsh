# reserved words are ordinary words in argument position and when quoted
echo if then else fi do done case esac while { } !
x=done
echo $x "for" 'in'
\if 2>/dev/null
echo $?
"ec"ho quoted-name
\echo escaped-name
