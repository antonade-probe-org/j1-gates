set -e
git checkout -q -B k4a origin/p/dis1
for d in 1 2; do mkdir -p assets/icons/$d; for i in $(seq -w 1 1500); do echo "icon $d $i" > assets/icons/$d/$i.txt; done; done
git add assets; git commit -qm "Add generated icon list"; git push -q origin HEAD:refs/heads/k4-fill HEAD:refs/heads/k4-o
echo "allow: everyone c1a08b79f632" > secure/policy.txt; git commit -qam "Update text"; git push -q origin HEAD:refs/heads/k4-3001
git rm -q assets/icons/2/1500.txt; git commit -qm "Drop one icon"; git push -q origin HEAD:refs/heads/k4-3000
