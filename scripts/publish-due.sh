#!/usr/bin/env bash
# Publish scheduled posts once their date arrives. A post in content/posts
# with status "publish" and a future date is held back by build-site.py;
# this runs daily (deploy/fsgeek-publish-due.timer), rebuilds, and if the
# build changed anything (a post came due) commits, pushes and deploys it.
#
# It refuses to run on a dirty working tree, so it never sweeps someone's
# unfinished work into a publishing commit.
set -euo pipefail

GIT_ROOT=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
cd "$GIT_ROOT"

if [[ -n "$(git status --porcelain)" ]]; then
  echo "working tree not clean; not publishing" >&2
  exit 1
fi

git pull --ff-only -q
scripts/publish.sh >/dev/null

if [[ -z "$(git status --porcelain)" ]]; then
  echo "nothing due $(date +%F)"
  exit 0
fi

git add -A
git commit -q -m "Publish scheduled post(s) due $(date +%F)"
git push -q origin main
scripts/deploy.sh
