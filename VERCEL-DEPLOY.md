# 🚀 Vercel Deployment Guide

## Prerequisites

1. **GitHub Account** - Create a repo for the project
2. **Vercel Account** - Sign up at vercel.com (free tier is fine)

---

## Method 1: Vercel Dashboard (Easiest - 3 minutes)

### Step 1: Push to GitHub

```bash
cd /root/.openclaw/workspace/groundmaintenance

# Create repo on GitHub.com first, then:
git remote add origin https://github.com/YOUR_USERNAME/groundmaintenance.git
git branch -M main
git push -u origin main
```

### Step 2: Import to Vercel

1. Go to https://vercel.com/new
2. Click **"Import Git Repository"**
3. Select your GitHub account and find `groundmaintenance` repo
4. Click **Import**

### Step 3: Configure (if needed)

Vercel will auto-detect it's a static site. Just confirm:

- **Framework Preset:** Other (or leave as detected)
- **Build Command:** (leave empty)
- **Output Directory:** (leave empty or `.`)
- **Install Command:** (leave empty)

Click **Deploy**

### Step 4: Add Custom Domain

1. After deployment, go to **Settings → Domains**
2. Add `groundmaintenance.com`
3. Follow DNS configuration instructions

**If domain is NOT on Vercel's nameservers:**

Add these DNS records at your domain registrar:

```
Type: CNAME
Name: @  (or www)
Value: cname.vercel-dns.com
```

**OR if your DNS doesn't support CNAME on root:**

```
Type: A
Name: @
Value: 76.76.21.21

Type: CNAME
Name: www
Value: cname.vercel-dns.com
```

---

## Method 2: Vercel CLI (Fastest for developers)

### Install Vercel CLI

```bash
npm i -g vercel
```

### Deploy

```bash
cd /root/.openclaw/workspace/groundmaintenance

# First deployment (follow prompts)
vercel

# Production deployment
vercel --prod
```

### Add Custom Domain

```bash
vercel domains add groundmaintenance.com
```

Follow the instructions to configure DNS.

---

## Method 3: GitHub Integration (Automatic Updates)

Once connected via Method 1, every git push automatically deploys:

```bash
# Make changes
git add .
git commit -m "Update content"
git push

# Vercel auto-deploys in ~30 seconds
```

---

## DNS Configuration Details

### Option A: Use Vercel Nameservers (Easiest)

At your domain registrar (where you bought groundmaintenance.com):

1. Change nameservers to:
   ```
   ns1.vercel-dns.com
   ns2.vercel-dns.com
   ```

2. Wait 5-30 minutes for propagation

3. Vercel automatically configures everything

### Option B: Keep Current Nameservers

Add these records at your current DNS provider:

**For root domain (groundmaintenance.com):**
```
A Record:
Name: @
Value: 76.76.21.21

CNAME Record (www):
Name: www
Value: cname.vercel-dns.com
```

**OR use CNAME flattening if supported:**
```
CNAME Record:
Name: @
Value: cname.vercel-dns.com
```

---

## Verification Checklist

After deployment:

- [ ] Visit https://groundmaintenance.com
- [ ] Check HTTPS is enabled (Vercel auto-provisions SSL)
- [ ] Test mobile responsiveness
- [ ] Verify chart image loads
- [ ] Click CTA button → should go to vibecodingclaude.com/en/
- [ ] Check page speed (Vercel CDN should be fast)

---

## Post-Deployment: SEO Indexing

### Submit to Google

1. Go to https://search.google.com/search-console
2. Add property: `groundmaintenance.com`
3. Verify ownership (Vercel makes this easy via DNS)
4. Submit sitemap: `https://groundmaintenance.com/sitemap.xml`
5. Request indexing for homepage

### Check Indexing

```
site:groundmaintenance.com
```

Should show results within 24-48 hours.

---

## Analytics (Optional)

Add before `</head>` in index.html:

```html
<!-- Vercel Analytics -->
<script defer src="/_vercel/insights/script.js"></script>
```

Or install via Vercel dashboard: Settings → Analytics → Enable

---

## Troubleshooting

### "Domain is already in use"
- Domain might be registered on another Vercel account
- Remove it from old account or transfer ownership

### "DNS propagation taking forever"
- DNS changes can take up to 48h (usually 5-30 min)
- Check status: `dig groundmaintenance.com`
- Flush local DNS: `ipconfig /flushdns` (Windows) or `sudo dscacheutil -flushcache` (Mac)

### "Site not updating after git push"
- Check Vercel dashboard → Deployments
- Look for build errors
- Try manual redeploy from dashboard

---

## Estimated Timeline

- **GitHub push:** 1 minute
- **Vercel import & deploy:** 2 minutes
- **Custom domain setup:** 2 minutes
- **DNS propagation:** 5-30 minutes
- **SSL certificate:** Automatic (instant)

**Total time to live site:** ~10 minutes (including DNS wait)

---

## Quick Commands Reference

```bash
# Initial setup
cd /root/.openclaw/workspace/groundmaintenance
git remote add origin https://github.com/YOUR_USERNAME/groundmaintenance.git
git push -u origin main

# Deploy with CLI
vercel --prod

# Add domain
vercel domains add groundmaintenance.com

# Check deployment status
vercel ls

# View logs
vercel logs groundmaintenance.com
```

---

**Ready to deploy? Let's go! ⚡**

Next step: Create the GitHub repo, then choose Method 1 (dashboard) or Method 2 (CLI).
