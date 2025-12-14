# 🚀 Simple Push to GitHub - 3 Steps

## ⚠️ Important: GitHub doesn't accept passwords anymore. You need a Personal Access Token.

---

## Step 1: Create Personal Access Token (2 minutes)

1. **Go to**: https://github.com/settings/tokens
2. Click **"Generate new token"** → **"Generate new token (classic)"**
3. **Name**: `QC Final Project`
4. **Expiration**: Choose 90 days (or your preference)
5. **Select scopes**: Check ✅ **"repo"** (this gives full access to repositories)
6. Scroll down and click **"Generate token"**
7. **⚠️ COPY THE TOKEN IMMEDIATELY** - it looks like: `ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`
   - You won't see it again!
   - Save it somewhere safe

---

## Step 2: Create Repository on GitHub (1 minute)

1. **Go to**: https://github.com/new
2. **Repository name**: `QC-Final-Project`
3. **Description**: `Quantum Shortcut Learning: VQC vs Classical Baselines`
4. **Visibility**: Choose Public or Private
5. **⚠️ IMPORTANT**: DO NOT check "Add a README file" or any other initialization options
6. Click **"Create repository"**

---

## Step 3: Push Your Code

**Option A: Interactive (Easiest)**
```bash
cd "/Users/ishikaa/Desktop/ Purdue University/Quantum Computing/QC - FInal Project"
git push -u origin main
```
When prompted:
- **Username**: `Ishi2611`
- **Password**: **Paste your Personal Access Token** (not your GitHub password!)

**Option B: One-line with token (Fastest)**
Replace `YOUR_TOKEN_HERE` with your actual token:
```bash
git remote set-url origin https://Ishi2611:YOUR_TOKEN_HERE@github.com/Ishi2611/QC-Final-Project.git
git push -u origin main
```

**Option C: Use the helper script**
```bash
./push_with_token.sh
```

---

## ✅ Done!

Your repository will be at: **https://github.com/Ishi2611/QC-Final-Project**

---

## Need Help?

If you get errors:
- **"Repository not found"** → Make sure you created the repo in Step 2
- **"Authentication failed"** → Make sure you're using the token (not password) and it has "repo" scope
- **"Permission denied"** → Your token might not have the "repo" scope - regenerate it

