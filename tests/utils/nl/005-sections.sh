printf '\\:\\:\\:\nh1\n\\:\\:\nb1\nb2\n\\:\nf1\n\\:\\:\\:\nh2\n\\:\\:\nb3\n' > s
nl s
nl -p s
nl -hn -bn -fa s
nl -d '@@' <<'X'
@@@@@@
head
@@@@
body
X
