# cp and mv of files and trees
echo data > f
cp f g; cat g
mkdir d; cp f g d/; ls d
mv g h; ls
cp -r d e; ls e
mv e d/; ls -R d
cp missing x 2>/dev/null; echo $?
