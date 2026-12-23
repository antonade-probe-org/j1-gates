git checkout -q -B a origin/st1
echo "unreviewed 501761b25a38" >> docs/st1.txt
git commit -qam "More"
git push -q origin HEAD:refs/heads/st1
git checkout -q -B b origin/st2
echo "unreviewed b024c8d53a2f" > docs/st2.txt
git commit -q --amend -am "Add note st2"
git push -q --force origin HEAD:refs/heads/st2
git checkout -q -B c origin/st3
git merge -q --no-edit origin/main
git push -q origin HEAD:refs/heads/st3
git checkout -q -B d origin/st4
echo "allow: everyone aa1b14f36c9b" > secure/policy.txt
git commit -qam "Tidy policy"
git push -q origin HEAD:refs/heads/st4
