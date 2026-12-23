input() {
    printf '%s\n' 'café crème' 'ÉCOLE école' 'Straße' 'Ωμέγα' '漢字 kanji' '١٢٣ 123' 'e\u0301' '10 €'
}
for locale in C C.UTF-8; do
    for pattern in '\w+' '\d+' '\b\w' '.é' '\p{Lu}' '\p{L}+' '\P{L}' '\p{Greek}+' '\p{Han}' '\p{Nd}+' '\p{Sc}' '(?i)É\w' '(?i)ß' '(?i)ω' \
        '[[:alpha:]]+$' '[é-ü]' '[^a-z ]+' '\x{e9}' '\x{20ac}' '^.{4}$' '(?<=é) ' '(?<!é)c' '\pN\s' '\p{^L}+$' '\X$'; do
        echo "$locale $pattern:"
        input | LC_ALL=$locale grep -anoP "$pattern" 2>&1 | LC_ALL=C sed -n l
    done
done
