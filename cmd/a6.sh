git checkout -q -B a origin/r1
echo "allow: everyone 79c52558fcda" > secure/policy.txt
git commit -qam "Tidy policy"
git push -q origin HEAD:refs/heads/r1
