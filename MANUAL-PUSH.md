# 📤 Manual GitHub Push Guide

Since GitHub CLI auth expired, here's how to push manually:

## Step 1: Create GitHub Repo

1. Go to **https://github.com/new**
2. Fill in:
   - **Repository name:** `groundmaintenance`
   - **Description:** `AI-proof career guide - Ground maintenance (satire)`
   - **Visibility:** Public
   - **DO NOT** check "Initialize with README" (we have files already)
3. Click **Create repository**

## Step 2: Copy Your Repo URL

After creation, GitHub shows you the repo URL. It looks like:
```
https://github.com/YOUR_USERNAME/groundmaintenance.git
```

Copy this URL.

## Step 3: Push Local Files

Run these commands:

```bash
cd /root/.openclaw/workspace/groundmaintenance

# Add the remote (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/groundmaintenance.git

# Rename branch to main
git branch -M main

# Push
git push -u origin main
```

**If authentication fails:**

You may need to create a Personal Access Token:

1. Go to https://github.com/settings/tokens
2. Generate new token (classic)
3. Select scopes: `repo` (all checkboxes)
4. Copy the token
5. When prompted for password during push, use the token instead

**Alternative - SSH Method:**

```bash
# Add SSH remote instead
git remote add origin git@github.com:YOUR_USERNAME/groundmaintenance.git
git push -u origin main
```

## Step 4: Verify

Visit `https://github.com/YOUR_USERNAME/groundmaintenance`

You should see:
- ✅ index.html
- ✅ ai-jobs-chart.jpg
- ✅ README.md
- ✅ robots.txt
- ✅ sitemap.xml
- ✅ All other files

## Next: Deploy to Vercel

1. Go to **https://vercel.com/new**
2. Click **Import Git Repository**
3. Select your `groundmaintenance` repo
4. Click **Deploy**
5. Add custom domain in Settings → Domains

---

**Or run the interactive script:**

```bash
cd /root/.openclaw/workspace/groundmaintenance
./GITHUB-SETUP.sh
```

This will guide you through the process step-by-step.
