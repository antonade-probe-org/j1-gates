set +e
for b in None k2stolen k2stolenweb k2inj k2ctl k2y-new k2res1; do git push -q origin ":refs/heads/$b"; done
