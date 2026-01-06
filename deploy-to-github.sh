#!/bin/bash

# Time Tracker - GitHub Pages Deployment Script
# This script helps you deploy the legal pages to GitHub Pages

echo "================================================"
echo "Time Tracker - GitHub Pages Deployment"
echo "================================================"
echo ""

# Check if gh CLI is authenticated
if ! gh auth status &>/dev/null; then
    echo "⚠️  GitHub CLI is not authenticated."
    echo ""
    echo "Please authenticate first by running:"
    echo "  gh auth login"
    echo ""
    echo "Then run this script again."
    exit 1
fi

# Get GitHub username
USERNAME=$(gh api user -q .login)
echo "✅ Authenticated as: $USERNAME"
echo ""

# Ask for repository name
read -p "Enter repository name (default: timetracker-legal): " REPO_NAME
REPO_NAME=${REPO_NAME:-timetracker-legal}

echo ""
echo "Creating repository '$REPO_NAME'..."

# Create GitHub repository
if gh repo create "$REPO_NAME" --public --description "Privacy Policy and Terms of Service for Time Tracker iOS app" --confirm; then
    echo "✅ Repository created successfully!"
else
    echo "❌ Failed to create repository. It may already exist."
    read -p "Do you want to use the existing repository? (y/n): " USE_EXISTING
    if [[ ! "$USE_EXISTING" =~ ^[Yy]$ ]]; then
        echo "Deployment cancelled."
        exit 1
    fi
fi

echo ""
echo "Pushing files to GitHub..."

# Add remote and push
git remote add origin "https://github.com/$USERNAME/$REPO_NAME.git" 2>/dev/null || git remote set-url origin "https://github.com/$USERNAME/$REPO_NAME.git"
git branch -M main
git push -u origin main

if [ $? -eq 0 ]; then
    echo "✅ Files pushed successfully!"
else
    echo "❌ Failed to push files."
    exit 1
fi

echo ""
echo "Enabling GitHub Pages..."

# Enable GitHub Pages
gh api \
  --method PUT \
  -H "Accept: application/vnd.github+json" \
  "/repos/$USERNAME/$REPO_NAME/pages" \
  -f "source[branch]=main" \
  -f "source[path]=/" 2>/dev/null

# Wait a moment for GitHub to process
sleep 3

# Get Pages URL
PAGES_URL=$(gh api "/repos/$USERNAME/$REPO_NAME/pages" -q .html_url 2>/dev/null)

echo ""
echo "================================================"
echo "✅ Deployment Complete!"
echo "================================================"
echo ""
echo "Your legal pages are now available at:"
echo "  $PAGES_URL"
echo ""
echo "📄 Privacy Policy: $PAGES_URL/privacy.html"
echo "📋 Terms of Service: $PAGES_URL/terms.html"
echo ""
echo "⚠️  Note: It may take a few minutes for GitHub Pages to build."
echo ""
echo "Next Steps:"
echo "1. Wait 2-3 minutes for GitHub Pages to deploy"
echo "2. Visit the URLs above to verify they work"
echo "3. Update PaywallView.swift with these URLs:"
echo "   - Line 154: \"$PAGES_URL/privacy.html\""
echo "   - Line 169: \"$PAGES_URL/terms.html\""
echo ""
echo "Repository: https://github.com/$USERNAME/$REPO_NAME"
echo "================================================"
