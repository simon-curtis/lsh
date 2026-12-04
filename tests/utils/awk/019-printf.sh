# printf and sprintf conversions, flags, widths, precisions and star arguments
awk 'BEGIN{printf "%d|%i|%5d|%-5d|%05d|%+d|% d\n", 42, -7.9, 3, 3, 3, 3, 3}'
awk 'BEGIN{printf "%s|%10s|%-10s|%.2s|%c|%c\n", "str", "right", "left", "trunc", 65, "word"}'
awk 'BEGIN{printf "%f|%.2f|%10.3f|%-10.1f|%e|%E\n", 3.14159, 3.14159, 2.5, 2.5, 12345.678, 0.000123}'
awk 'BEGIN{printf "%g|%G|%g|%g|%.3g\n", 100000, 1e-10, 1234567, 0.0001, 3.14159}'
awk 'BEGIN{printf "%x|%X|%o|%#x|%#o|%u\n", 255, 255, 8, 255, 8, 42}'
awk 'BEGIN{printf "%*d|%-*d|%.*f\n", 5, 1, 4, 2, 2, 3.14159}'
awk 'BEGIN{printf "%%|%5%|100%%\n"}'
awk 'BEGIN{s = sprintf("%03d-%s", 7, "x"); print s, length(s)}'
awk 'BEGIN{printf("%s %s\n", "with", "parens")}'
awk 'BEGIN{printf "%d %d\n", "12abc", "abc"}'
awk 'BEGIN{printf "no newline"}'; echo
awk 'BEGIN{printf "%.0f %.0f %.0f\n", 0.5, 1.5, 2.5}'
awk 'BEGIN{printf "%d\n", 2^53}'
