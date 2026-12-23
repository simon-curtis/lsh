export TZ=UTC
touch -d @1000000000.1234567 a
stat -c '%.7X %.7Y' a
touch -a -d @1000000001.5 a
stat -c '%.7X %.7Y' a
touch -r a b
stat -c '%.7X %.7Y' b
touch -m -r a -d @5,5 c
stat -c '%.1Y' c
touch -d '2001-01-01 00:00:01.25 UTC' a
stat -c '%y' a
touch -d @-1.25 a
stat -c '%y %.2Y %Y' a
touch -d @1.x a
echo "rc=$?"
touch first
echo x > second
[ first -nt second ] || echo ordered
echo x > first
touch second
[ first -nt second ] || echo ordered
touch -d '1 day ago' a
[ a -ot second ] && echo older
