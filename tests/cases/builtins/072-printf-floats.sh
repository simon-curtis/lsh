# printf works in 80-bit extended precision, which %a shows as it is
for value in 0 -0 1 1.5 0.1 255 -2.5 0x1p3 1e400 nan -inf 1e-4940; do printf '%a %A|' "$value" "$value" 2>/dev/null; done; echo
for value in 0 0.1 255 1.999999 15.9999; do printf '%.0a %.1a %.3a %.18a|' "$value" "$value" "$value" "$value"; done; echo
printf '%12a|%-12a|%012a|%+a|% a|%#a|%#.0a\n' 1.5 1.5 1.5 1.5 1.5 1 1
printf '%f\n%.20f\n%.30g\n%.40e\n' 1e30 0.1 0.1 0.1
printf '%.3f %.0f %.0f %.0e %.0e %.3e\n' 1.0005 0.5 1.5 0.095 9.5 9.9996
printf '%#.0f %#.0e %#g %#.3g %g %g %G\n' 3 3 100000 1e10 100000 1000000 1e-100
printf '%e %g\n' 1e4000 1e-4900
printf '%010f|%-8F|%08.3f|%+.1f\n' inf nan -2.5 -0
for value in 0x10 0x1.8p1 .5 5. 1,5 1.5x 1e abc '' ' ' '3 ' ' 3' 0x "'A" 1e5000 1e-5000; do
  printf '%f\n' "$value" 2>&1 | sed 's/^.*printf: //'
  printf '%f' "$value" >/dev/null 2>&1; echo "status $?"
done
