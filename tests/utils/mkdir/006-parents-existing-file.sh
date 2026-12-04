touch f
mkdir -p f/x 2>&1
echo "rc=$?"
mkdir -p g/h g/h/i
ls -R g
