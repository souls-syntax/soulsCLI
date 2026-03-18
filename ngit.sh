#!/usr/bin/bash

# set -x
FLAG=false

if [[ -d ".git" ]]; then
  OPTION=$(gum choose --ordered "add" "commit" "push")
  if [[ -n "$(git remote)" ]]; then
    FLAG=true
  fi
else 
  OPTION=$(gum choose --ordered "init")
fi

if [[ "$OPTION" == "add" ]]; then
  
  FILE=$(gum input --placeholder "Which files to choose")
  gum confirm "Add these files?" && git add "$FILE"

elif [[ "$OPTION" == "commit" ]]; then
  
  TYPE=$(gum choose "fix" "feat" "docs" "style" "refactor" "test" "chore" "revert")
  SCOPE=$(gum input --placeholder "scope")

  test -n "$SCOPE" && SCOPE="($SCOPE)"

  SUMMARY=$(gum input --value "$TYPE$SCOPE: " --placeholder "Summary of this change")
  DESCRIPTION=$(gum write --placeholder "Details of this change")

  gum confirm "Commit changes?" && git commit -m "$SUMMARY" -m "$DESCRIPTION"

elif [[ "$OPTION" == "init" ]]; then

  gum confirm "Initialise git repo?" && git init

elif [[ "$OPTION" == "push" ]]; then
  if [[ "$FLAG" == true ]]; then
    BRANCH=$(gum input --placeholder "Which branch to choose?")
    gum confirm "Confirm this branch: $BRANCH" && git push origin "$BRANCH"
  else
    REMOTE=$(gum input --placeholder "Specify your remote:")
    gum confirm "Add this remote: $REMOTE" && git remote add origin "$REMOTE"
  fi
fi

