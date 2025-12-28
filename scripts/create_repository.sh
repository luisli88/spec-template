#!/bin/bash
# Script to create a new project repository
# Usage: ./create_repository.sh <project-name> <remote-git-url>
# Note: Execute this script from the root of the main repository

if [ $# -ne 2 ]; then
  echo "Usage: $0 <project-name> <remote-git-url>"
  exit 1
fi

PROJECT_NAME="$1"
REMOTE_URL="$2"
PROJECTS_DIR="projects"

# Create projects directory if it doesn't exist
if [ ! -d "$PROJECTS_DIR" ]; then
  echo "Creating projects directory..."
  mkdir "$PROJECTS_DIR"
fi

echo "Creating folder $PROJECT_NAME in $PROJECTS_DIR/..."
mkdir "$PROJECTS_DIR/$PROJECT_NAME"
cd "$PROJECTS_DIR/$PROJECT_NAME"

echo "Initializing git repository..."
git init

echo "Adding README..."
echo "# $PROJECT_NAME" > README.md

echo "Adding remote repository..."
git remote add origin "$REMOTE_URL"

echo "First commit..."
git add .
git commit -m "Initial project commit"

echo "Repository $PROJECT_NAME created."
