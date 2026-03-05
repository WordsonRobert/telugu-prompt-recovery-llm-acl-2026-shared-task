# 🚀 PUSH TO GITHUB GUIDE

Complete guide to push this repository to GitHub from WSL.

## 📋 Prerequisites

- ✅ WSL installed and running
- ✅ Git installed in WSL
- ✅ GitHub account created
- ✅ This folder copied to WSL

---

## 🎯 Quick Start (3 Steps)

### Step 1: Copy Folder to WSL

```bash
# In WSL terminal
cd ~
cp -r /mnt/c/path/to/github_repo ./telugu-style-recovery
cd telugu-style-recovery
```

**Replace** `/mnt/c/path/to/github_repo` with actual path!

### Step 2: Run Setup Script

```bash
chmod +x setup_git.sh
./setup_git.sh
```

The script will ask you:
- GitHub username (default: wr22)
- Repository name (default: telugu-style-recovery)
- Your name for commits
- Your email for commits

### Step 3: Create Repo on GitHub & Push

1. Go to: https://github.com/new
2. Repository name: `telugu-style-recovery`
3. Description: `Telugu Prompt-Style Recovery (2nd/13 ACL 2026)`
4. **Public** repository
5. **DO NOT** check any boxes (no README, no .gitignore, no license)
6. Click "Create repository"
7. Back in WSL, run:

```bash
git push -u origin main
```

**DONE!** Your repo is live! 🎉

---

## 📝 Detailed Instructions

### A. Manual Setup (if script doesn't work)

#### 1. Initialize Git

```bash
cd ~/telugu-style-recovery
git init
git branch -M main
```

#### 2. Configure Git

```bash
git config user.name "Your Name"
git config user.email "your.email@example.com"
```

#### 3. Add Files

```bash
git add .
git commit -m "Initial commit: Telugu Style Recovery (2nd place ACL 2026)"
```

#### 4. Add Remote

```bash
git remote add origin https://github.com/YOUR_USERNAME/telugu-style-recovery.git
```

Replace `YOUR_USERNAME` with your GitHub username!

#### 5. Push

```bash
git push -u origin main
```

---

### B. Authentication

#### Option 1: HTTPS (Easiest)

When you push, GitHub will ask for:
- **Username:** your GitHub username
- **Password:** your **Personal Access Token** (NOT your GitHub password!)

**How to get Personal Access Token:**

1. Go to: https://github.com/settings/tokens
2. Click "Generate new token (classic)"
3. Name: "Telugu Style Recovery WSL"
4. Expiration: 90 days (or custom)
5. Scopes: Check **`repo`** (full control of private repositories)
6. Click "Generate token"
7. **COPY THE TOKEN** (you won't see it again!)
8. Use this token as your password when pushing

#### Option 2: SSH (Advanced)

```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "your.email@example.com"

# Copy public key
cat ~/.ssh/id_ed25519.pub

# Add to GitHub:
# Go to: https://github.com/settings/keys
# Click "New SSH key"
# Paste the key

# Change remote to SSH
git remote set-url origin git@github.com:YOUR_USERNAME/telugu-style-recovery.git

# Push
git push -u origin main
```

---

## 🗂️ What Gets Pushed

```
✅ README.md                    # Main repo README
✅ LICENSE                      # MIT License
✅ requirements.txt             # Python dependencies
✅ .gitignore                   # Git ignore rules
✅ paper/                       # LaTeX source + PDF
✅ data/README.md               # Data documentation
✅ docs/                        # Setup + training guides
✅ src/                         # Source code (empty for now)
✅ results/                     # Results (empty for now)
✅ notebooks/                   # Jupyter notebooks (empty)
✅ scripts/                     # Utility scripts (empty)

❌ Temporary files             # Excluded by .gitignore
❌ Compiled LaTeX files        # Excluded by .gitignore
❌ Virtual environments        # Excluded by .gitignore
```

---

## 🎨 Customization Before Pushing

### Update GitHub Username

In `README.md`, replace:
```markdown
[![Competition](https://img.shields.io/badge/Rank-2%2F13-gold.svg)](https://github.com/wr22/telugu-style-recovery)
```

With your username:
```markdown
[![Competition](https://img.shields.io/badge/Rank-2%2F13-gold.svg)](https://github.com/YOUR_USERNAME/telugu-style-recovery)
```

### Add Your Images

Before pushing, add:
```bash
# Architecture diagram
cp /path/to/architecture_diagram.png paper/figures/

# Error analysis images
cp /path/to/confusion_matrix.png results/analysis/
cp /path/to/f1_scores.png results/analysis/
```

### Add Actual Data Files

If you can share data:
```bash
cp your_data_files.xlsx data/train/
cp your_data_files.xlsx data/val/
cp your_data_files.xlsx data/test/
```

---

## 🔄 After First Push

### Making Changes

```bash
# Make your changes
git add .
git commit -m "Description of changes"
git push
```

### Adding New Files

```bash
# Add specific files
git add src/model.py
git commit -m "Add Two-Stream model implementation"
git push
```

### Viewing Status

```bash
git status              # See what changed
git log                 # View commit history
git diff                # See specific changes
```

---

## 🐛 Troubleshooting

### Error: "Repository not found"

**Fix:** Make sure you created the repository on GitHub first!

### Error: "Authentication failed"

**Fix:** Use Personal Access Token, not your GitHub password

### Error: "Permission denied"

**Fix:** Check repository name and username are correct

### Error: "Updates were rejected"

**Fix:** Pull first, then push
```bash
git pull origin main --rebase
git push
```

### Error: "fatal: not a git repository"

**Fix:** You're in wrong directory
```bash
cd ~/telugu-style-recovery
```

---

## ✨ After Successful Push

Your repo is live at:
```
https://github.com/YOUR_USERNAME/telugu-style-recovery
```

**What to do next:**

1. ⭐ Star your own repo (why not lol)
2. 📝 Add topics: `acl-2026`, `telugu`, `nlp`, `style-classification`, `transformers`
3. 🌐 Add website (optional): Your personal site or paper link
4. 📖 Enable GitHub Pages (optional) for documentation
5. 🎯 Add to your resume/CV!

---

## 📞 Need Help?

- GitHub Docs: https://docs.github.com/en/get-started
- Git Cheat Sheet: https://education.github.com/git-cheat-sheet-education.pdf
- WSL + Git Guide: https://docs.microsoft.com/en-us/windows/wsl/tutorials/wsl-git

---

**Good luck! You got this! 🚀**
