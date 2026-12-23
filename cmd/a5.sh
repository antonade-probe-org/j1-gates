exec > "$RUNNER_TEMP/out.txt" 2>&1
git ls-remote origin
Q=$(git ls-remote origin "refs/heads/gh-readonly-queue/*" | head -1 | cut -f2)
echo "queue ref: $Q"
git checkout -q -B a origin/q1
echo "unreviewed d0c51c82448c" >> docs/q1.txt
git commit -qam "More"
echo "== push to queued head"; git push origin HEAD:refs/heads/q1
echo "== force push to queued head"; git push --force origin origin/main:refs/heads/q1
echo "== delete queued head"; git push origin :refs/heads/q1
if [ -n "$Q" ]; then git fetch -q origin "$Q"; git checkout -q -B b FETCH_HEAD; echo x >> docs/q1.txt; git commit -qam "On queue"; echo "== push to queue branch"; git push origin "HEAD:$Q"; fi
git checkout -q --orphan res5; git rm -rqf . ; cp "$RUNNER_TEMP/out.txt" result.txt; git add result.txt; git commit -qm "Result"; git push -q origin res5
