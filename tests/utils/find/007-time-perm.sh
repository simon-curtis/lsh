mkdir t
printf 'a\n' > t/old
printf 'b\n' > t/new
touch -d '2020-01-01 00:00:00' t/old
touch -d '2024-01-01 00:00:00' t/new
find t -newer t/old -type f
find t -mtime +365 -type f | sort
find t -mmin -5 -type d
chmod 444 t/old
chmod 644 t/new
find t -perm 444
find t -perm -u+w -type f
find t -perm /a+w -type f
find t -perm -a+w -type f
