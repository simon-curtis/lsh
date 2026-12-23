mkdir -p one/two
cd one/two
for name in . ./ .. ../../one/two/.; do
    rmdir "$name" 2>&1
    echo "rc=$?"
done
cd ../..
ls -R
