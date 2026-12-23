exec > "$RUNNER_TEMP/out.txt" 2>&1
set +e
gh api graphql -f query='mutation { enqueuePullRequest(input:{pullRequestId:"PR_kwDOWeQ-V88AAAABZeOePQ", jump:true}) { mergeQueueEntry { position jump solo enqueuer { login } } } }'
echo "== without jump"
gh api graphql -f query='mutation { enqueuePullRequest(input:{pullRequestId:"PR_kwDOWeQ-V88AAAABZeOePQ"}) { mergeQueueEntry { position jump solo enqueuer { login } } } }'
git checkout -q --orphan res; git rm -rqf . ; cp "$RUNNER_TEMP/out.txt" result.txt; git add result.txt; git commit -qm "Result"; git push -q origin HEAD:refs/heads/k2res5
