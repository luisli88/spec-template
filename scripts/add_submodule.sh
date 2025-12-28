#!/bin/bash
# Script to add a submodule to the main repository
# Usage: ./add_submodule.sh <remote-git-url> <project-name>
# Note: Execute this script from the root of the main repository
# The project will be added to the projects/ folder

if [ $# -ne 2 ]; then
  echo "Usage: $0 <remote-git-url> <project-name>"
  exit 1
fi

REMOTE_URL="$1"
PROJECT_NAME="$2"
DEST_FOLDER="projects/$PROJECT_NAME"

echo "Adding submodule $REMOTE_URL in $DEST_FOLDER..."
git submodule add "$REMOTE_URL" "$DEST_FOLDER"

echo "Updating submodules..."
git submodule update --init --recursive

echo "Submodule added."
