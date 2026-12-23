# an interactive shell sources ~/.lshrc in place of ~/.bashrc, an interactive login shell sources it after the profile, and --rcfile wins over both
echo 'echo from-bashrc' > .bashrc
echo 'echo hi' | "$BASH" -i 2>/dev/null
echo 'echo from-lshrc' > .lshrc
echo 'echo hi' | "$BASH" -i 2>/dev/null
echo 'echo from-rcfile' > custom.rc
echo 'echo hi' | "$BASH" --rcfile custom.rc -i 2>/dev/null
echo 'echo hi' | "$BASH" --norc -i 2>/dev/null
"$BASH" -c 'echo scripted'
echo 'echo from-profile' > .profile
echo 'echo hi' | "$BASH" --login -i 2>/dev/null
"$BASH" --login -c 'echo login-scripted'
rm .profile
rm .bashrc
echo 'echo hi' | "$BASH" -i 2>/dev/null
mkdir -p dirhome
echo 'echo from-dir-home-bashrc' > dirhome/.bashrc
mkdir dirhome/.lshrc
echo 'echo hi' | HOME="$PWD/dirhome" "$BASH" -i 2>/dev/null
