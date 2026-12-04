printf 'a\nb\nc\nd\ne\n' > f
sed 'n;d' f
sed -n 'n;p' f
sed 'N;s/\n/-/' f
sed '$!N;P;D' f
sed '$!N;s/\n/ /' f
printf 'x\ny\n' | sed ':a;N;$!ba;s/\n/+/g'
