touch t
mkdir c
ln -r t c/hard 2>&1
echo "rc=$?"
ls c
