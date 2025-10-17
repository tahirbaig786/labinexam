# Step 1: Initialize a Git repository
git init

# Step 2: Add all project files to staging
git add .

# Step 3: Commit with a message
git commit -m "Initial commit - student portal base setup"

# Step 4: Create and switch to a new branch 'feature-login'
git checkout -b feature-login

# Step 5: (Make small change in app.js, then run)
git add app.js
git commit -m "Add login feature logic in app.js"

# Step 6: Switch back to main branch
git checkout main

# Step 7: (Make change in style.css, then run)
git add style.css
git commit -m "Update main layout styles in style.css"

# Step 8: Merge feature-login into main
git merge feature-login

# Step 9: If there are merge conflicts:
# (Open conflicted files, edit manually to fix, then run:)
git add .
git commit -m "Resolve merge conflicts between main and feature-login"

# Step 10: View differences
git diff          # shows unstaged changes
git diff --staged # shows staged changes

# Step 11: Undo changes if needed
git reset                # unstage files
git checkout -- filename  # discard local changes in a file
# Example:
git checkout -- style.css

# Step 12: Tag the latest commit
git tag v1.0

# Verify the tag
git tag
