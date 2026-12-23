# with no profile and no ~/.bashrc a shell still reads ~/.lshrc, and a directory of that name leaves ~/.bashrc in its place
echo 'echo from-lshrc' > .lshrc
echo 'echo hi' | "$BASH" -i 2>/dev/null
mkdir -p dirhome
echo 'echo from-dir-home-bashrc' > dirhome/.bashrc
mkdir dirhome/.lshrc
echo 'echo hi' | HOME="$PWD/dirhome" "$BASH" -i 2>/dev/null
