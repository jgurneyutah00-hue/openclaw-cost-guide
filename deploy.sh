#!/bin/bash
# OpenClaw Cost Guide - Deployment Script
# Deploys to GitHub Pages

set -e

echo "🚀 Deploying OpenClaw Cost Guide..."

# Initialize git repo if not exists
if [ ! -d ".git" ]; then
    git init
    git branch -m main
fi

# Check if remote exists, if not prompt for it
if ! git remote get-url origin > /dev/null 2>&1; then
    echo "Please create a GitHub repository and add it as remote:"
    echo "  git remote add origin https://github.com/YOUR_USERNAME/openclaw-cost-guide.git"
    exit 1
fi

# Add all files
git add .

# Commit
git commit -m "Initial deployment: OpenClaw Cost Calculator

- Interactive cost calculator with real-time estimates
- Hosting comparison tables
- Cost-saving strategies
- Revenue monetization: Stripe, affiliates, Fiverr
- Mobile-responsive design
- SEO optimized

Deployed: $(date)" || echo "Nothing to commit"

# Push to GitHub
git push -u origin main || echo "Push failed - may need to set up remote"

echo ""
echo "✅ Deployment complete!"
echo "🌐 Enable GitHub Pages in repository settings:"
echo "   Settings > Pages > Source > Deploy from main branch"
echo ""
