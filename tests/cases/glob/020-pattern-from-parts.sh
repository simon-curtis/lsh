# a pattern assembled from variables and literals
mkdir out; touch out/app-1.0.tar out/app-1.1.tar out/lib-1.0.tar
name=app ver='1.?'
echo out/$name-$ver.tar
echo out/"$name"-*
echo out/$name-"$ver".tar
