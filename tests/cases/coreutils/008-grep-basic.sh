# grep status and common flags
printf 'apple\nBanana\ncherry pie\n' > f
grep an f
grep -i banana f
grep -v an f
grep -c e f
grep -n pie f
grep -q apple f && echo found
grep -q zzz f; echo $?
grep x missing 2>/dev/null; echo $?
