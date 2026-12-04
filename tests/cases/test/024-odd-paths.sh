# paths with trailing slashes and nested names
mkdir -p 'dir with space/in'
touch 'dir with space/in/f'
[ -d 'dir with space/' ] && echo d
[ -f 'dir with space/in/f' ] && echo f
[ -f 'dir with space/in/f/' ] || echo not-with-slash
[ -e '' ] || echo empty-path
