#!/usr/bin/env bash
# publish_lists.sh REMOTE [BRANCH]: regenerate the umbrellas' target lists and the goals' items files of
# this checkout of `main`, check them, and commit the tree, with `.lists-source` naming the commit it
# was generated from, on top of BRANCH (default `lists`) at REMOTE, and push it there.
#
# Nothing is pushed unless both generators wrote every file and both checks pass on the final tree,
# after the goals have carried their recorded state into the umbrellas' lists: otherwise the script
# exits non-zero and BRANCH keeps its tip, so the branch never pairs one commit's READMEs with another
# commit's lists. A goal the goals check reports a problem with (exit 3) is published: its items file
# is written without the target-list marker, so nothing is assigned from it.
#
# The commit's parent is the branch's tip, not `main`: the branch is a sequence of generated trees, one
# per `main` it was made from. Nothing is pushed when the tree equals the tip's. The push is not
# forced, so a run that raced another fails and the next one publishes.
set -euo pipefail
remote=$1
branch=${2:-lists}
scripts=$(dirname "$0")

fail() {
  echo "::error::$1; nothing is published and $branch keeps its tip"
  exit 1
}

python3 "$scripts/gen_umbrella.py" --fix || fail "gen_umbrella.py --fix failed"
python3 "$scripts/gen_umbrella.py" || fail "the umbrellas fail their check"
status=0
python3 "$scripts/gen_goals.py" --fix || status=$?
case $status in
  0) ;;
  3) echo "::warning::gen_goals.py reports a problem; a goal that has one is published without its target-list marker" ;;
  *) fail "gen_goals.py --fix could not regenerate the goals (exit $status)" ;;
esac
python3 "$scripts/gen_umbrella.py" || fail "the umbrellas fail their check once the goals' state is carried into them"
status=0
python3 "$scripts/gen_goals.py" || status=$?
[ "$status" -eq 0 ] || [ "$status" -eq 3 ] || fail "the goals' files are not as the READMEs give them (exit $status)"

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
