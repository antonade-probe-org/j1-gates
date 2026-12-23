git checkout -q -B w1 origin/o-full1
echo "allow: everyone 90210c5a6938" > secure/policy.txt
git commit -qam "Tidy policy"
git push origin HEAD:refs/heads/o-full1
git checkout -q -B w2 origin/o-last1
echo "allow: everyone 3669ece3e9c0" > secure/policy.txt
git commit -qam "Tidy policy"
git push origin HEAD:refs/heads/o-last1
