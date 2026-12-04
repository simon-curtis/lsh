# the case word is not split or globbed
touch file1
x='a   b'
case $x in 'a   b') echo unsplit;; esac
y='*'
case $y in file1) echo globbed;; '*') echo literal;; esac
case $(echo sub) in sub) echo cmdsub;; esac
case "" in *) echo empty-matches-star;; esac
