# GitHub Push Instructions

## Important: GitHub Authentication

GitHub no longer accepts passwords for git operations. You need a **Personal Access Token (PAT)** instead.

## Step 1: Create a Personal Access Token

1. Go to: https://github.com/settings/tokens
2. Click **"Generate new token"** → **"Generate new token (classic)"**
3. Give it a name: "QC Final Project"
4. Select scopes: Check **"repo"** (this gives full repository access)
5. Click **"Generate token"**
6. **COPY THE TOKEN IMMEDIATELY** (you won't see it again!)

## Step 2: Create the Repository on GitHub

1. Go to: https://github.com/new
2. Repository name: `QC-Final-Project` (or any name you prefer)
3. Description: "Quantum Shortcut Learning: VQC vs Classical Baselines"
4. Make it **Public** or **Private** (your choice)
5. **DO NOT** check "Initialize with README"
6. Click **"Create repository"**

## Step 3: Push Using the Token

When you run `git push`, it will ask for:
- **Username**: `Ishi2611`
- **Password**: **Paste your Personal Access Token here** (not your GitHub password!)

## Alternative: Use GitHub CLI (Easier)

If you have GitHub CLI installed:
```bash
gh auth login
gh repo create QC-Final-Project --public --source=. --remote=origin --push
```

