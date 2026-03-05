# ⚡ QUICK START

The absolute fastest way to get your repo on GitHub.

## 🎯 Prerequisites (5 min)

1. **WSL is installed** (if not: `wsl --install` in PowerShell)
2. **Git is installed in WSL** (check: `git --version`)
   - If not: `sudo apt update && sudo apt install git`
3. **GitHub account exists** (if not: create at github.com)

## 🚀 Push to GitHub (5 min)

### 1. Copy to WSL

```bash
# Open WSL terminal
cd ~
cp -r /mnt/c/Users/YourName/Downloads/github_repo ./telugu-style-recovery
cd telugu-style-recovery
```

### 2. Run Magic Script

```bash
./setup_git.sh
```

Answer the prompts:
- GitHub username: `wr22` (or yours)
- Repo name: `telugu-style-recovery`
- Your name: `Wordson Robert`
- Your email: `wr24ms190@iiserkol.ac.in`

### 3. Create Repo on GitHub

While script runs:
1. Open: https://github.com/new
2. Name: `telugu-style-recovery`
3. Public
4. **Don't** check any boxes
5. Create!

### 4. Push!

```bash
git push -u origin main
```

When asked for password, use **Personal Access Token**:
- Get it: https://github.com/settings/tokens
- Click: Generate new token (classic)
- Check: `repo`
- Copy token
- Paste as password

**DONE!** 🎉

Your repo: `https://github.com/YOUR_USERNAME/telugu-style-recovery`

---

## 📝 One-Liner for Pros

```bash
cd ~ && cp -r /mnt/c/path/to/github_repo ./telugu-style-recovery && cd telugu-style-recovery && ./setup_git.sh && git push -u origin main
```

(Replace `/mnt/c/path/to/github_repo` first!)

---

## 🐛 If Something Breaks

**Script fails?**
```bash
# Manual way (copy-paste these)
git init
git branch -M main
git config user.name "Your Name"
git config user.email "your@email.com"
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/USERNAME/telugu-style-recovery.git
git push -u origin main
```

**Push fails?**
- Make sure repo exists on GitHub
- Use Personal Access Token as password (NOT GitHub password!)

---

## ✨ After Push

Add files you forgot:
```bash
# Add your images
git add paper/figures/architecture_diagram.png
git commit -m "Add architecture diagram"
git push
```

Update something:
```bash
# Edit files
git add .
git commit -m "Updated README"
git push
```

---

**That's it! See you on GitHub! 🚀**
