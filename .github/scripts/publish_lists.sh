#!/usr/bin/env bash
# publish_lists.sh REMOTE [BRANCH]: commit the working tree, with `.lists-source` naming the commit
# it was generated from, on top of BRANCH (default `lists`) at REMOTE, and push it there.
#
# Run in a checkout of `main` after the generators have written their files. The commit's parent is
# the branch's tip, not `main`: the branch is a sequence of generated trees, one per `main` it was
# made from. Nothing is pushed when the tree equals the tip's. The push is not forced, so a run that
# raced another fails and the next one publishes.
set -euo pipefail
remote=$1
branch=${2:-lists}
source=$(git rev-parse HEAD)
printf '%s\n' "$source" > .lists-source
# -f: a repository that ignores dotfiles must not drop the stamp.
git add -A
git add -f .lists-source
tree=$(git write-tree)
parent=$(git ls-remote "$remote" "refs/heads/$branch" | cut -f1)
if [ -n "$parent" ]; then
  git fetch --quiet --depth=1 "$remote" "refs/heads/$branch"
  if [ "$(git rev-parse 'FETCH_HEAD^{tree}')" = "$tree" ]; then
    echo "$branch is already the lists of $source"
    exit 0
  fi
fi
commit=$(git commit-tree "$tree" ${parent:+-p "$parent"} -m "lists of main at $source")
git push --quiet "$remote" "$commit:refs/heads/$branch"
echo "published $commit on $branch: the lists of $source"
