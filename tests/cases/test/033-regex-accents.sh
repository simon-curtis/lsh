# letters outside ASCII belong to the character classes
LC_ALL=C.UTF-8
for class in alpha alnum lower upper punct digit space print; do
    for letter in é É ß 日 «; do
        [[ $letter =~ ^[[:$class:]]$ ]] && echo "$letter is $class"
    done
done
[[ 'un été' =~ [[:alpha:]]+$ ]]
echo "$BASH_REMATCH"
