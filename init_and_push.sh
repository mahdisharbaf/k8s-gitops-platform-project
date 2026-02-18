#!/bin/bash
set -e

# Initialize git repository if not already initialized
if [ ! -d ".git" ]; then
  git init
  echo "Initialized empty Git repository"
fi

# Add all files
git add .

# Commit changes
git commit -m "Initial commit: k8s-gitops-platform structure"

# Instructions for pushing to remote
echo ""
echo "Files committed successfully."
echo "To push to the remote repository, run the following commands:"
echo ""
echo "git remote add origin https://github.com/myuser/k8s-gitops-demo.git"
echo "git branch -M main"
echo "git push -u origin main"
