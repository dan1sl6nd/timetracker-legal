# GitHub Pages Deployment Guide

This guide explains how to deploy your Time Tracker legal pages to GitHub Pages.

## Option 1: Automated Deployment (Recommended)

### Prerequisites
- GitHub CLI installed (`brew install gh`)
- GitHub account

### Steps

1. **Authenticate with GitHub CLI** (if not already done):
   ```bash
   gh auth login
   ```
   Follow the prompts to authenticate.

2. **Run the deployment script**:
   ```bash
   cd docs
   ./deploy-to-github.sh
   ```

3. **Follow the prompts**:
   - Enter a repository name (or press Enter for default: `timetracker-legal`)
   - The script will create the repository and deploy your pages

4. **Wait 2-3 minutes** for GitHub Pages to build

5. **Verify deployment**:
   - Visit the URL provided by the script
   - Check that privacy.html and terms.html load correctly

6. **Update your app**:
   - Copy the URLs from the script output
   - Update `PaywallView.swift` lines 154 and 169 with your actual URLs

---

## Option 2: Manual Deployment

### Prerequisites
- GitHub account
- Git installed

### Steps

1. **Create a new repository on GitHub**:
   - Go to https://github.com/new
   - Repository name: `timetracker-legal` (or any name you prefer)
   - Set to Public
   - Don't initialize with README (we already have one)
   - Click "Create repository"

2. **Push your code**:
   ```bash
   cd docs
   git remote add origin https://github.com/YOUR_USERNAME/timetracker-legal.git
   git branch -M main
   git push -u origin main
   ```
   Replace `YOUR_USERNAME` with your GitHub username.

3. **Enable GitHub Pages**:
   - Go to your repository on GitHub
   - Click "Settings" tab
   - Click "Pages" in the left sidebar
   - Under "Source":
     - Select branch: `main`
     - Select folder: `/ (root)`
   - Click "Save"

4. **Wait for deployment**:
   - GitHub will show a message saying your site is being deployed
   - Wait 2-3 minutes for the build to complete
   - Refresh the Pages settings to see your URL

5. **Get your URLs**:
   Your pages will be available at:
   - Landing page: `https://YOUR_USERNAME.github.io/timetracker-legal/`
   - Privacy Policy: `https://YOUR_USERNAME.github.io/timetracker-legal/privacy.html`
   - Terms of Service: `https://YOUR_USERNAME.github.io/timetracker-legal/terms.html`

6. **Update your app**:
   Edit `Time Tracker/Views/Onboarding/PaywallView.swift`:

   **Line 154** (Privacy Policy):
   ```swift
   if let url = URL(string: "https://YOUR_USERNAME.github.io/timetracker-legal/privacy.html") {
   ```

   **Line 169** (Terms of Service):
   ```swift
   if let url = URL(string: "https://YOUR_USERNAME.github.io/timetracker-legal/terms.html") {
   ```

---

## Option 3: Custom Domain (Optional)

If you have a custom domain (e.g., `timetracker.app`), you can configure it:

1. **Add CNAME file**:
   ```bash
   echo "timetracker.app" > CNAME
   git add CNAME
   git commit -m "Add custom domain"
   git push
   ```

2. **Configure DNS** (in your domain provider):
   Add these DNS records:
   ```
   Type: CNAME
   Name: @ (or www)
   Value: YOUR_USERNAME.github.io
   ```

3. **Update GitHub Pages settings**:
   - Go to Settings → Pages
   - Enter your custom domain
   - Enable "Enforce HTTPS" (after DNS propagates)

4. **Update app URLs**:
   - Privacy: `https://timetracker.app/privacy.html`
   - Terms: `https://timetracker.app/terms.html`

---

## Verification Checklist

After deployment, verify:

- [ ] Landing page loads at your GitHub Pages URL
- [ ] Privacy Policy page displays correctly
- [ ] Terms of Service page displays correctly
- [ ] All links work (click through from landing page)
- [ ] Pages are mobile-responsive (test on phone)
- [ ] No broken links or missing images
- [ ] HTTPS is enabled (should be automatic with GitHub Pages)

---

## Troubleshooting

### "404 Not Found" after deployment
- Wait 2-3 minutes for GitHub Pages to build
- Check that GitHub Pages is enabled in repository settings
- Verify the branch and folder are set correctly

### "Permission denied" when pushing
- Make sure you're authenticated: `gh auth status`
- Or use personal access token for HTTPS
- Or set up SSH keys

### Pages not updating after changes
- Changes can take a few minutes to deploy
- Check the "Actions" tab for build status
- Try a hard refresh (Cmd+Shift+R on Mac)

### Custom domain not working
- DNS changes can take 24-48 hours to propagate
- Verify DNS records are correct
- Make sure CNAME file is in repository root

---

## Updating Pages Later

When you need to update your Privacy Policy or Terms:

1. **Edit the HTML files** in `docs/`
2. **Commit and push changes**:
   ```bash
   cd docs
   git add .
   git commit -m "Update privacy policy"
   git push
   ```
3. **Wait 1-2 minutes** for GitHub Pages to rebuild

---

## Support

If you encounter issues:
- Check GitHub Pages documentation: https://docs.github.com/pages
- Verify repository is public (GitHub Pages free tier requires public repos)
- Check GitHub status: https://www.githubstatus.com

---

## Alternative Hosting Options

If you prefer not to use GitHub Pages:

1. **Netlify**: Drag and drop the `docs/` folder to https://app.netlify.com/drop
2. **Vercel**: Connect your GitHub repo at https://vercel.com
3. **CloudFlare Pages**: Deploy via GitHub integration
4. **Your own domain**: Upload files to any web hosting service

All options support HTTPS, which is required for production apps.
