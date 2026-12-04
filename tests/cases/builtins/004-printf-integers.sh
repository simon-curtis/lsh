# printf %d %i %x %X %o %u with flags
printf '%d %i %x %X %o\n' 42 -7 255 255 8
printf '[%05d][%-5d][%+d][% d][%5d]\n' 42 42 42 42 -42
printf '%#x %#o\n' 31 31
printf '%.3d|%08.3d\n' 7 7
printf '%u\n' 5
