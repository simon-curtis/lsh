# gensub with groups, a global flag, a chosen match and a target
awk 'BEGIN{print gensub(/([a-z]+)-([0-9]+)/, "\\2:\\1", "g", "ab-12 cd-34")}'
awk 'BEGIN{print gensub(/o/, "0", 2, "foo boo")}'
awk 'BEGIN{print gensub(/o/, "[&]", "g", "foo")}'
awk 'BEGIN{print gensub(/x/, "y", "g", "none")}'
echo 'hello world' | awk '{print gensub(/(\w+) (\w+)/, "\\2 \\1", 1); print}'
awk 'BEGIN{s = "aaa"; t = gensub(/a/, "b", "G", s); print s, t}'
awk 'BEGIN{print gensub(/b/, "\\0\\0", "g", "abc")}'
