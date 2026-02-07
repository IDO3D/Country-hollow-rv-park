# Push Country Hollow Website to GitHub

## Prerequisites Checklist
- [ ] GitHub account created (github.com)
- [ ] Git installed on your computer
- [ ] Personal Access Token or SSH key set up

---

## Step 1: Install Git (if not already installed)

### Option A: Download Git
Go to [git-scm.com](https://git-scm.com) and download for Windows
- Run installer
- Keep default settings
- Restart PowerShell after installation

### Option B: Install via Chocolatey (if you have admin access)
```powershell
choco install git -y
```

### Option C: Install via Windows Package Manager
```powershell
winget install Git.Git
```

**Verify installation:**
```powershell
git --version
```

---

## Step 2: Create GitHub Repository

1. Go to [github.com/new](https://github.com/new)
2. **Repository name**: `country-hollow-rv-park`
3. **Description**: `The only RV park with river access in Shawnee, Oklahoma`
4. **Visibility**: Public (so we can deploy with Vercel)
5. **Initialize**: Do NOT check "Initialize with README" (we already have files)
6. Click **"Create repository"**

You'll see a page with commands. Copy your repository URL:
- **HTTPS**: `https://github.com/YOUR_USERNAME/country-hollow-rv-park.git`
- **SSH**: `git@github.com:YOUR_USERNAME/country-hollow-rv-park.git`

---

## Step 3: Push Your Code

### In PowerShell (from your project directory):

```powershell
cd "C:\Users\Najas\Desktop\Country-Hollow"

# Initialize git repository
git init

# Configure git (one-time setup)
git config user.name "Your Name"
git config user.email "your.email@gmail.com"

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: Country Hollow RV Park website - production ready"

# Add remote (replace with YOUR repo URL from GitHub)
git remote add origin https://github.com/YOUR_USERNAME/country-hollow-rv-park.git

# Push to GitHub (it will ask for your GitHub username/password or token)
git push -u origin main
```

**If you get error about "main" branch:**
```powershell
git branch -M main
git push -u origin main
```

---

## Step 4: Authenticate with GitHub

When you run `git push`, GitHub will ask for authentication:

### Option A: Personal Access Token (Recommended)
1. Go to [github.com/settings/tokens](https://github.com/settings/tokens)
2. Click "Generate new token" → "Generate new token (classic)"
3. Give it a name: "Country Hollow Deploy"
4. Check: ✓ repo, ✓ workflow
5. Click "Generate token"
6. **Copy the token** (you'll only see it once!)
7. In PowerShell, paste it when asked for "password"

### Option B: SSH Key
1. Generate SSH key:
```powershell
ssh-keygen -t ed25519 -C "your.email@gmail.com"
# Press Enter to accept defaults
```

2. Add to GitHub:
```powershell
cat $env:USERPROFILE\.ssh\id_ed25519.pub
# Copy output and paste into: github.com/settings/keys
```

3. Push using SSH:
```powershell
git remote set-url origin git@github.com:YOUR_USERNAME/country-hollow-rv-park.git
git push -u origin main
```

---

## Step 5: Verify on GitHub

1. Go to `https://github.com/YOUR_USERNAME/country-hollow-rv-park`
2. You should see:
   - ✓ CountryHollowWebsite.html
   - ✓ DEPLOYMENT_GUIDE.md
   - ✓ PRE_DEPLOYMENT_CHECKLIST.md
   - ✓ QUICK_DEPLOY.md
   - ✓ public/ folder with images & videos
   - ✓ package.json, vercel.json
   - ✓ All other project files

---

## Subsequent Pushes (Next Time)

After your initial push, any future updates are simple:

```powershell
cd "C:\Users\Najas\Desktop\Country-Hollow"

# Make your changes...

# Stage changes
git add .

# Commit
git commit -m "Description of changes"

# Push
git push
```

---

## Troubleshooting

### Error: "fatal: not a git repository"
```powershell
git init
```

### Error: "Permission denied (publickey)"
- SSH key not added to GitHub
- Use HTTPS URL or add SSH key to [github.com/settings/keys](https://github.com/settings/keys)

### Error: "fatal: 'origin' does not appear to be a 'git' repository"
```powershell
git remote add origin https://github.com/YOUR_USERNAME/country-hollow-rv-park.git
```

### Error: "403 Forbidden"
- Token expired or has insufficient permissions
- Create new token at [github.com/settings/tokens](https://github.com/settings/tokens)

---

## Next Steps After GitHub Push

1. Go to [Vercel.com](https://vercel.com)
2. Sign up with GitHub
3. Click "New Project"
4. Select `country-hollow-rv-park` repository
5. Click "Deploy"
6. **Your site is LIVE!** ✅

---

**Done?** Your site is now versioned, backed up, and ready for continuous deployment!
