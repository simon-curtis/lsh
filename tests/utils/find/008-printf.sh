mkdir -p t/a
printf 'hello\n' > t/a/x
chmod 444 t/a/x
find t -printf '%p|%f|%h|%P|%d|%y\n' | sort
find t -type f -printf '%s %m %M\n'
find t -printf '%-6f|%5d|\n' | sort
find t -type f -printf 'a\tb\\c' ; echo
touch -d '2021-03-04 05:06:07' t/a/x
TZ=UTC find t -type f -printf '%TY-%Tm-%Td %TH:%TM %T@\n'
