# compound commands nest on one line
for i in 1 2 3 4; do if ((i%2)); then case $i in 1) echo one;; *) echo odd;; esac; else echo even; fi; done
while true; do { if true; then break; fi; }; done; echo out
for i in 1; do (case $i in 1) echo "sub $i";; esac); done
for i in 1 2; do case $i in 2) echo two ;; esac done
