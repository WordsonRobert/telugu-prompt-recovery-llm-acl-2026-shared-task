#!/bin/bash

# =============================================================================
# Git Setup and Push Script for Telugu Style Recovery Project
# =============================================================================

echo "🚀 Telugu Style Recovery - Git Setup Script"
echo "=============================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_green() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_yellow() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_red() {
    echo -e "${RED}✗ $1${NC}"
}

# Check if git is installed
if ! command -v git &> /dev/null; then
    print_red "Git is not installed. Please install git first."
    exit 1
fi

print_green "Git is installed"

# Get GitHub username
echo ""
read -p "Enter your GitHub username (default: wr22): " GITHUB_USER
GITHUB_USER=${GITHUB_USER:-wr22}

# Get repository name
read -p "Enter repository name (default: telugu-style-recovery): " REPO_NAME
REPO_NAME=${REPO_NAME:-telugu-style-recovery}

echo ""
echo "📦 Repository: https://github.com/$GITHUB_USER/$REPO_NAME"
echo ""

# Initialize git if not already initialized
if [ ! -d ".git" ]; then
    print_yellow "Initializing Git repository..."
    git init
    print_green "Git repository initialized"
else
    print_green "Git repository already initialized"
fi

# Configure git user (if not already configured)
if [ -z "$(git config user.name)" ]; then
    echo ""
    read -p "Enter your name for git commits: " GIT_NAME
    git config user.name "$GIT_NAME"
    print_green "Git user name configured"
fi

if [ -z "$(git config user.email)" ]; then
    read -p "Enter your email for git commits: " GIT_EMAIL
    git config user.email "$GIT_EMAIL"
    print_green "Git user email configured"
fi

# Create .gitkeep files for empty directories
print_yellow "Creating .gitkeep files for empty directories..."
touch checkpoints/.gitkeep
touch data/train/.gitkeep
touch data/val/.gitkeep
touch data/test/.gitkeep
touch results/predictions/.gitkeep
touch results/analysis/.gitkeep
touch results/metrics/.gitkeep
print_green ".gitkeep files created"

# Add all files
print_yellow "Adding files to git..."
git add .
print_green "Files added"

# Create initial commit
print_yellow "Creating initial commit..."
git commit -m "Initial commit: Telugu Style Recovery (2nd place ACL 2026)" -m "- Two-Stream Cross-Attention architecture
- F1 Score: 0.2588 on test set
- Complete paper, code, and documentation
- Ready for ACL 2026 submission"
print_green "Initial commit created"

# Check if remote exists
if git remote get-url origin &> /dev/null; then
    print_yellow "Remote 'origin' already exists. Updating..."
    git remote set-url origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"
else
    print_yellow "Adding remote 'origin'..."
    git remote add origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"
fi
print_green "Remote configured: https://github.com/$GITHUB_USER/$REPO_NAME.git"

# Set default branch to main
git branch -M main

echo ""
echo "=============================================="
echo "🎯 Next Steps:"
echo "=============================================="
echo ""
echo "1. Create repository on GitHub:"
echo "   → Go to: https://github.com/new"
echo "   → Repository name: $REPO_NAME"
echo "   → Description: Telugu Prompt-Style Recovery (2nd/13 ACL 2026)"
echo "   → Public repository"
echo "   → DO NOT initialize with README, .gitignore, or license"
echo "   → Click 'Create repository'"
echo ""
echo "2. Push to GitHub:"
echo "   ${GREEN}git push -u origin main${NC}"
echo ""
echo "3. If you have SSH keys configured, use:"
echo "   git remote set-url origin git@github.com:$GITHUB_USER/$REPO_NAME.git"
echo "   git push -u origin main"
echo ""
echo "4. If push fails due to authentication:"
echo "   → Generate personal access token: https://github.com/settings/tokens"
echo "   → Use token as password when prompted"
echo ""
echo "=============================================="
echo "✨ Repository ready to push!"
echo "=============================================="
echo ""

# Ask if user wants to push now
read -p "Do you want to push to GitHub now? (y/n): " PUSH_NOW

if [ "$PUSH_NOW" = "y" ] || [ "$PUSH_NOW" = "Y" ]; then
    print_yellow "Pushing to GitHub..."
    if git push -u origin main; then
        echo ""
        print_green "Successfully pushed to GitHub! 🎉"
        echo ""
        echo "Your repository is now live at:"
        echo "https://github.com/$GITHUB_USER/$REPO_NAME"
        echo ""
    else
        echo ""
        print_red "Push failed. Please check:"
        echo "1. Repository exists on GitHub"
        echo "2. You have push permissions"
        echo "3. Authentication is configured"
        echo ""
        echo "You can manually push later with:"
        echo "   git push -u origin main"
        echo ""
    fi
else
    echo ""
    print_yellow "Skipped push. You can push later with:"
    echo "   git push -u origin main"
    echo ""
fi

echo "Done! ✨"
