input() {
    printf '%s\n' 'aaab' 'hello hello' 'level' '((a)(b))' '2024-01-02' 'abab' 'aabb' '"quoted" text'
}
for pattern in '(?>a+)b' '(?>a+)ab' 'a++b' 'a*+ab' '\w{2,3}+b' '(\w)\1' '\b(\w+) \1\b' '(\w)(\w)\w\2\1' '(?<year>\d{4})-(?<month>\d\d)' \
    '(?<pair>ab)\k<pair>' "(?'pair'ab)\\k'pair'" '(?P<pair>ab)(?P=pair)' '(ab)\k{1}' '(ab)\g1' '(ab)\g{-1}' '(ab)\g{+0}' '\((?:[^()]++|(?R))*\)' \
    '(?<word>\w)(?&word)b$' '^(a(?1)?b)$' '(?|(a)|(b))\1' '(a)?(?(1)a|b)' '(")?\w+(?(1)")' '(?(DEFINE)(?<two>\d\d))(?&two)-(?&two)' \
    'a(?:b|bb)' 'a+?' '(a|ab)(b?)' 'x*'; do
    echo "$pattern:"
    input | grep -noP "$pattern" 2>&1
    echo "status $?"
done
