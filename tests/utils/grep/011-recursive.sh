mkdir -p d/sub d/skip
printf 'needle\n' > d/one.txt
printf 'needle\n' > d/sub/two.log
printf 'hay\n' > d/sub/three.txt
printf 'needle\n' > d/skip/four.txt
grep -r needle d | sort
grep -rl needle d | sort
grep -r --include='*.txt' needle d | sort
grep -r --exclude='*.txt' needle d | sort
grep -r --exclude-dir=skip needle d | sort
cd d && grep -r needle | sort
