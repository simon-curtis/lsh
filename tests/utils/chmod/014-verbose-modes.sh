# needs: file-modes
exec 2>&1
umask 022
touch f
mkdir d s
chmod 755 d
chmod 2755 s
for mode in 600 644 u+x +x -x g=u u=g,o= a= +t +s 4644 755 0755 00755 +111 =644 u+X u+x,g+X go+X ug=o; do
    chmod 640 f
    chmod -v "$mode" f
    chmod -c "$mode" f
done
for mode in 755 0755 00755 =755 2755 6755 755 u=rwx,go=rx g-s g+s g=rx,g-s a+t 1777 +X; do
    chmod -v "$mode" s
done
chmod -v 700 d
chmod -v 644 f
chmod -v -w f
chmod -v -r -x f d
chmod -v -- -044 f
chmod -v -- u+rw f
mkdir -p t/a
touch t/a/x t/b
chmod -Rv go-rwx t | sort
chmod -Rv go-rwx t | sort
chmod -Rc a+rX t | sort
chmod -Rc a+rX t
