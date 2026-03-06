#!/bin/bash
# GitHub Setup Script for groundmaintenance

echo "🚀 Setting up GitHub repo for groundmaintenance"
echo ""

# Check if we're in the right directory
if [ ! -f "index.html" ]; then
    echo "❌ Error: Please run this from the groundmaintenance directory"
    exit 1
fi

echo "📝 Step 1: Create GitHub repo manually"
echo ""
echo "Go to: https://github.com/new"
echo ""
echo "Settings:"
echo "  - Repository name: groundmaintenance"
echo "  - Description: AI-proof career guide - Ground maintenance (satire)"
echo "  - Public repo"
echo "  - DO NOT initialize with README (we already have files)"
echo ""
echo "Then copy the repo URL (should be: https://github.com/YOUR_USERNAME/groundmaintenance.git)"
echo ""
read -p "Enter your GitHub repo URL: " REPO_URL

if [ -z "$REPO_URL" ]; then
    echo "❌ No URL provided. Exiting."
    exit 1
fi

echo ""
echo "🔗 Setting up remote..."
git remote remove origin 2>/dev/null
git remote add origin "$REPO_URL"

echo "📤 Pushing to GitHub..."
git branch -M main
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ SUCCESS! Repo pushed to GitHub"
    echo ""
    echo "🔗 Your repo: ${REPO_URL%.git}"
    echo ""
    echo "📋 Next steps:"
    echo "1. Go to vercel.com/new"
    echo "2. Import your GitHub repo"
    echo "3. Deploy (no config needed)"
    echo "4. Add custom domain: groundmaintenance.com"
    echo ""
else
    echo ""
    echo "❌ Push failed. You may need to authenticate:"
    echo "   git push -u origin main"
fi
