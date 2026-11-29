#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if [[ -n "$(git status -s)" ]]; then
  echo "The working directory is dirty. Please commit any pending changes."
  exit 1
fi

echo "Preparing gh-pages worktree"
rm -rf public
git worktree prune
rm -rf .git/worktrees/public/

git worktree add -B gh-pages public origin/gh-pages

echo "Copying static site files"
rm -rf public/*
cp -R site/. public/

echo "Updating gh-pages branch"
cd public
git add --all
if git diff --cached --quiet; then
  echo "No changes to publish."
else
  git commit -m "Publishing to gh-pages (publish_to_ghpages.sh)"
  git push origin gh-pages
fi
