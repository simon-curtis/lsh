# match sets RSTART and RLENGTH, and fills an array with the groups
awk 'BEGIN{print match("foobar", /o+/), RSTART, RLENGTH}'
awk 'BEGIN{print match("foobar", /z/), RSTART, RLENGTH}'
awk 'BEGIN{if (match("key=value", /([a-z]+)=([a-z]+)/, m)) print m[0], m[1], m[2], m[1, "start"], m[2, "length"]}'
echo 'abc123def' | awk 'match($0, /[0-9]+/) {print substr($0, RSTART, RLENGTH)}'
awk 'BEGIN{print match("aaa", /^/), RLENGTH}'
