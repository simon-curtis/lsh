# %'d groups thousands where the locale does
LC_ALL=en_US.UTF-8
printf "%'d %'d %'d %'.2f %'15d|%'015d|%'.10d\n" 999 1000 -1234567 1234567.891 1234567 1234567 1234567
printf "%'g %'e %'s\n" 123456 1234567 1234567
LC_ALL=C.UTF-8
printf "%'d\n" 1234567
