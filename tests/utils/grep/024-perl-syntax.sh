input() {
    printf '%s\n' 'Foo bar' 'foo BAR' 'a.b*c' 'tab	here' 'x1_y2-z3' 'A#B' 'back\slash' 'end'
}
for pattern in '(?i)FOO' '(?i:foo) bar' 'f(?i)OO' '(?i)foo(?-i) bar' '(?x) f o o # comment' '(?#note)foo' '\QA#B\E' '\Qa.b*c' 'a\.b\*c' \
    '\x41' '\x{41}#\x42' '\t' '\h' '\H+' '\d\D' '\w+' '\W' '\s\S' '[[:upper:]]{2,}' '[[:^alnum:]_]' '[\d_]+' '[^\w\s]' '[]a]' '[a\]]' '[\w-]+' \
    '\bbar\b' '(?i)\bBAR$' '\Aend\z' 'end\Z' '\N+r' '\R' 'o{2}' 'o{,2}\b' '\\' '\101' '\cI' '\o{101}' '(?s).+' '(?^i:FOO)' '(*UTF)foo' '\X.' \
    'foo(*SKIP)(*FAIL)|\w+' '(?U)\w+' 'o{2' '[a-c[:digit:]]+'; do
    echo "$pattern:"
    input | grep -noP "$pattern" 2>&1
    echo "status $?"
done
