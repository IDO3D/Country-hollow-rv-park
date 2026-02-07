# Auto-Push to GitHub - Country Hollow RV Park
# Script for: IDO3D/country-hollow-rv-park
# Execute this in PowerShell from the project directory

$github_username = "IDO3D"
$repo_name = "country-hollow-rv-park"
$repo_url = "https://github.com/$github_username/$repo_name.git"

Write-Host "================================" -ForegroundColor Cyan
Write-Host "Country Hollow RV Park" -ForegroundColor Cyan
Write-Host "GitHub Auto-Push Script" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Check if git is installed
Write-Host "Checking for Git installation..." -ForegroundColor Yellow
try {
    $gitVersion = git --version
    Write-Host "✓ Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Git not found! Please install Git from: https://git-scm.com" -ForegroundColor Red
    Write-Host "After installation, restart PowerShell and run this script again." -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Repository Details:" -ForegroundColor Cyan
Write-Host "  Username: $github_username" -ForegroundColor White
Write-Host "  Repo: $repo_name" -ForegroundColor White
Write-Host "  URL: $repo_url" -ForegroundColor White
Write-Host ""

# Initialize git if needed
if (-not (Test-Path ".git")) {
    Write-Host "Initializing Git repository..." -ForegroundColor Yellow
    git init
    Write-Host "✓ Git repository initialized" -ForegroundColor Green
} else {
    Write-Host "✓ Git repository already initialized" -ForegroundColor Green
}

# Configure git user (optional - only if not configured)
Write-Host ""
Write-Host "Configuring Git user..." -ForegroundColor Yellow
git config user.name "IDO3D"
git config user.email "your.email@example.com"
Write-Host "✓ Git user configured" -ForegroundColor Green

# Add all files
Write-Host ""
Write-Host "Staging files..." -ForegroundColor Yellow
git add .
$stagedCount = git diff --cached --name-only | Measure-Object -Line
Write-Host "✓ Staged $($stagedCount.Lines) files" -ForegroundColor Green

# Create commit
Write-Host ""
Write-Host "Creating commit..." -ForegroundColor Yellow
git commit -m "Deploy: Country Hollow RV Park website production-ready

- Scrollytelling experience with hero video
- Complete rates section with pricing & amenities
- Guest reviews section
- Footer with social media links
- Responsive mobile design
- 60fps GPU-accelerated animations
- WCAG accessibility compliance
- SEO optimized metadata
- Ready for Vercel deployment"

Write-Host "✓ Commit created" -ForegroundColor Green

# Check if remote exists
Write-Host ""
Write-Host "Configuring remote repository..." -ForegroundColor Yellow
$remoteExists = git remote get-url origin 2>$null
if ($remoteExists) {
    Write-Host "✓ Remote 'origin' already configured" -ForegroundColor Green
} else {
    Write-Host "Adding remote 'origin'..." -ForegroundColor White
    git remote add origin $repo_url
    Write-Host "✓ Remote 'origin' added: $repo_url" -ForegroundColor Green
}

# Verify main branch
Write-Host ""
Write-Host "Verifying branch..." -ForegroundColor Yellow
$currentBranch = git rev-parse --abbrev-ref HEAD
if ($currentBranch -eq "main") {
    Write-Host "✓ On 'main' branch" -ForegroundColor Green
} elseif ($currentBranch -eq "master") {
    Write-Host "Renaming 'master' to 'main'..." -ForegroundColor Yellow
    git branch -M main
    Write-Host "✓ Branch renamed to 'main'" -ForegroundColor Green
} else {
    Write-Host "Creating and switching to 'main' branch..." -ForegroundColor Yellow
    git checkout -b main
    Write-Host "✓ Created and switched to 'main' branch" -ForegroundColor Green
}

# Push to GitHub
Write-Host ""
Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
Write-Host "Note: You may be prompted for credentials. Use your GitHub Personal Access Token as password." -ForegroundColor Cyan
Write-Host ""

try {
    git push -u origin main
    Write-Host ""
    Write-Host "================================" -ForegroundColor Green
    Write-Host "✓ SUCCESS! Code pushed to GitHub" -ForegroundColor Green
    Write-Host "================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Repository URL: https://github.com/$github_username/$repo_name" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Yellow
    Write-Host "1. Go to Vercel.com" -ForegroundColor White
    Write-Host "2. Sign up with GitHub" -ForegroundColor White
    Write-Host "3. Click 'New Project'" -ForegroundColor White
    Write-Host "4. Select the '$repo_name' repository" -ForegroundColor White
    Write-Host "5. Click 'Deploy'" -ForegroundColor White
    Write-Host ""
    Write-Host "Your website will be LIVE in 1-2 minutes! 🚀" -ForegroundColor Green
    
} catch {
    Write-Host ""
    Write-Host "✗ Push failed!" -ForegroundColor Red
    Write-Host "Error: $_" -ForegroundColor Red
    Write-Host ""
    Write-Host "Troubleshooting:" -ForegroundColor Yellow
    Write-Host "- Verify GitHub credentials" -ForegroundColor White
    Write-Host "- Check repository exists: https://github.com/$github_username/$repo_name" -ForegroundColor White
    Write-Host "- Use Personal Access Token (not password)" -ForegroundColor White
    Write-Host "  Get token: https://github.com/settings/tokens" -ForegroundColor White
    exit 1
}
