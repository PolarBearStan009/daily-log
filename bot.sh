#!/bin/bash

for i in {1..15}
do
  echo "update $i at $(date)" >> log.txt
  git add .
  GIT_AUTHOR_DATE="$(date -d "$i days ago")" \
  GIT_COMMITTER_DATE="$(date -d "$i days ago")" \
  git commit -m "update $i"
done

