for pattern in '(a' 'a)' '[a' '*a' 'a**' '\' '(?<n>a' '(?<n>a)(?<n>b)' '\k<none>' '\1' '(?<=a+)b' '(?<=a*)' 'a{2,1}' '[z-a]' '[[:nope:]]' '\p{Nope}' \
    '\x{110000}' '(?z)' '(?' '(?<1a>b)' '(?&gone)' '(?2)' '(?(1)a|b|c)' '\c' '\g' '(*NOPE)' '[[.a.]]' '\Ea{1}{' 'a{70000}' '\N{name}' '\L'; do
    echo "$pattern:"
    echo ab | grep -P "$pattern" 2>&1
    echo "status ${PIPESTATUS[1]}"
done
echo ab | grep -qP '(a' 2>/dev/null; echo "status $?"
echo ab | grep -sP '(a' 2>&1; echo "status $?"
