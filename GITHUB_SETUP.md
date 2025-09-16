# GitHub Repository Setup Guide

This guide explains how to configure your GitHub repository for public contributions.

## 🛡️ Branch Protection Rules (Required)

### Setup Steps
1. Go to your GitHub repository
2. Click **Settings** → **Branches**
3. Click **Add rule**
4. Branch name pattern: `main`

### Recommended Settings
- ✅ **Require a pull request before merging**
  - Require approvals: `1`
  - Dismiss stale PR approvals when new commits are pushed
- ✅ **Require status checks to pass before merging**
  - Require branches to be up to date before merging
- ✅ **Require conversation resolution before merging**
- ✅ **Include administrators** (Apply rules to admins too)

## 📧 Repository Settings

### Basic Settings
- **Issues**: Enable (for bug reports and feature requests)
- **Projects**: Enable (for project management)
- **Wiki**: Disable (usually not needed)

### Security Settings
- **Dependency graph**: Enable
- **Dependabot alerts**: Enable
- **Dependabot security updates**: Enable

## 🏷️ Labels (Optional)

### Priority
- `priority: high`, `priority: medium`, `priority: low`

### Type
- `type: bug`, `type: enhancement`, `type: documentation`, `type: question`

### Platform
- `platform: android`, `platform: ios`, `platform: web`, `platform: both`

## ✅ Setup Checklist

- [ ] Branch protection rules configured
- [ ] Issue/PR templates working
- [ ] CI/CD workflows working
- [ ] Contributing guidelines reviewed
- [ ] Security policy reviewed

## 🧪 Testing

1. Create a test branch
2. Make a small change
3. Create a Pull Request
4. Try direct push to main branch (should fail)

Your repository is now ready for safe public contributions! 🚀
