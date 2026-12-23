export LC_ALL=C.UTF-8
characters() { printf '%b\n' 'a' '\u00b2' '\u00bd' '\u0663' '\u2167' '\u2177' '\u24b6' '\u24d0' '\u2460' '\u0301' '\u093e' '\u094d' '\u05b4' '\u20dd' '\u01c5' '\u1f88' '\u00aa' '\u02b0' '\u0295' '\u00a0' '\u0085' '\u2003' '\u2028' '\u200b' '\ufe0f' '\U1f170' '\u0378' '\u20ac' '\u00df'; }
for class in alpha digit alnum upper lower space blank punct print graph cntrl; do
    echo "$class: $(characters | grep -an "^[[:$class:]]\$" | cut -d: -f1 | tr '\n' ' ')"
done
echo "word: $(characters | grep -an '^\w$' | cut -d: -f1 | tr '\n' ' ')"
