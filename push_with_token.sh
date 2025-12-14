#!/bin/bash
# Script to push to GitHub using Personal Access Token

echo "=========================================="
echo "GitHub Push with Personal Access Token"
echo "=========================================="
echo ""
echo "IMPORTANT: GitHub requires a Personal Access Token (not password)"
echo ""
echo "If you haven't created a token yet:"
echo "1. Go to: https://github.com/settings/tokens"
echo "2. Click 'Generate new token' → 'Generate new token (classic)'"
echo "3. Name it: 'QC Final Project'"
echo "4. Check 'repo' scope"
echo "5. Click 'Generate token' and COPY IT"
echo ""
read -p "Do you have a Personal Access Token ready? (y/n): " has_token

if [ "$has_token" != "y" ]; then
    echo ""
    echo "Please create a token first, then run this script again."
    exit 1
fi

echo ""
echo "Repository will be: https://github.com/Ishi2611/QC-Final-Project.git"
read -p "Does this repository exist on GitHub? (y/n): " repo_exists

if [ "$repo_exists" != "y" ]; then
    echo ""
    echo "Please create the repository first:"
    echo "1. Go to: https://github.com/new"
    echo "2. Name: QC-Final-Project"
    echo "3. DO NOT initialize with README"
    echo "4. Click 'Create repository'"
    echo ""
    read -p "Press Enter after creating the repository..."
fi

echo ""
echo "Setting up remote..."
git remote remove origin 2>/dev/null
git remote add origin https://github.com/Ishi2611/QC-Final-Project.git

echo ""
echo "Pushing to GitHub..."
echo "When prompted:"
echo "  Username: Ishi2611"
echo "  Password: Paste your Personal Access Token (not your GitHub password!)"
echo ""
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "✅ Successfully pushed to GitHub!"
    echo "=========================================="
    echo "Repository: https://github.com/Ishi2611/QC-Final-Project"
else
    echo ""
    echo "=========================================="
    echo "❌ Push failed. Common issues:"
    echo "=========================================="
    echo "1. Repository doesn't exist - create it first"
    echo "2. Wrong token - make sure you copied the full token"
    echo "3. Token expired - generate a new one"
    echo "4. Token doesn't have 'repo' scope - regenerate with repo access"
fi

