# the match that starts first wins, and of those the longest, whatever order the branches are in
matches() {
    [[ $1 =~ $2 ]]
    echo "$2: $? $(printf '<%s>' "${BASH_REMATCH[@]}")"
}
matches ab 'a|ab'
matches foobar 'foo|foobar'
matches abc '|a'
matches abc '(|a)'
matches ab 'a?(ab)?'
matches abcd 'bc|abcd'
matches xabcab '(a|ab)(c|bcd)?'
matches abcd '(a|ab)(c|bcd)(d*)'
matches aab '(a*)(ab)*(b*)'
matches ab '((a)|b)*'
matches abab '(ab|a)(bab)?'
matches b '(a*)*'
matches b '(a*)+'
matches xyz '(x)|(y)'
shopt -s nocasematch
matches ABC 'a|abc'
