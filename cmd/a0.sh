set -e
git checkout -q -B main origin/main
mkdir -p secure .github docs
echo "allow: none" > secure/policy.txt
echo "/secure/ @antonadeyang2" > CODEOWNERS
printf '{\n  "name": "j1-gates",\n  "version": "1.0.0",\n  "private": true,\n  "dependencies": {\n    "left-pad": "1.2.0"\n  }\n}\n' > package.json
printf 'version: 2\nupdates:\n  - package-ecosystem: npm\n    directory: /\n    schedule:\n      interval: weekly\n' > .github/dependabot.yml
git add -A
git commit -qm "Add project files"
git push -q origin main
for b in full1 full2 full3 last1 last2 stale1 dis1 queue1; do git push -q origin main:refs/heads/p/$b; done
for i in 1 2 3; do git checkout -q -B st$i main; echo "reviewed $i" > docs/st$i.txt; git add -A; git commit -qm "Add note $i"; git push -q origin st$i; done
