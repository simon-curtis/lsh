# length, index, substr, tolower and toupper
awk 'BEGIN{print length("hello"), length(""), length(12345), length(1/4)}'
echo 'some words here' | awk '{print length, length()}'
awk 'BEGIN{print index("foobar", "bar"), index("foobar", "x"), index("aaa", "a"), index("", "")}'
awk 'BEGIN{print substr("hello", 2, 3), substr("hello", 3), substr("hello", 0), substr("hello", 5, 10)}'
awk 'BEGIN{print toupper("MiXed 123"), tolower("MiXed 123")}'
awk 'BEGIN{s = "abc"; s = s s; print s, length(s)}'
