# GitHub Repository Setup Guide

This guide explains how to properly configure your GitHub repository to protect the main branch and ensure proper contribution workflow.

## Branch Protection Rules

### Setting up Branch Protection

1. Go to your GitHub repository
2. Click on **Settings** tab
3. Click on **Branches** in the left sidebar
4. Click **Add rule** or **Add branch protection rule**

### Recommended Branch Protection Settings

#### For `main` branch:

- [x] **Require a pull request before merging**
  - [x] Require approvals: `1` (or more)
  - [x] Dismiss stale PR approvals when new commits are pushed
  - [x] Require review from code owners (if you have CODEOWNERS file)

- [x] **Require status checks to pass before merging**
  - [x] Require branches to be up to date before merging
  - [x] Select the following status checks:
    - `Android CI`
    - `Web CI` 
    - `PR Check`

- [x] **Require conversation resolution before merging**

- [x] **Require signed commits** (optional but recommended)

- [x] **Require linear history** (optional)

- [x] **Include administrators** (recommended to apply rules to admins too)

- [x] **Restrict pushes that create files** (optional)

#### For `develop` branch (if you use Git Flow):

- [x] **Require a pull request before merging**
- [x] **Require status checks to pass before merging**
- [x] **Require conversation resolution before merging**

## Code Owners

Create a `.github/CODEOWNERS` file to automatically request reviews from specific people:

```
# Global owners
* @your-username

# Android specific
sample-android-single-activity/ @android-team-member

# Web specific  
sample-web-vanilla-js-mpa/ @web-team-member

# Documentation
*.md @docs-team-member
```

## Repository Settings

### General Settings

1. **Repository name**: Keep it descriptive
2. **Description**: Add a clear description
3. **Topics**: Add relevant tags (e.g., `android`, `web`, `javascript`, `kotlin`, `sample-app`)
4. **Website**: Add your project website if available

### Features

- [x] **Issues**: Enable for bug reports and feature requests
- [x] **Projects**: Enable for project management
- [x] **Wiki**: Optional, enable if you want documentation wiki
- [x] **Discussions**: Optional, enable for community discussions

### Security

- [x] **Dependency graph**: Enable to track dependencies
- [x] **Dependabot alerts**: Enable for security alerts
- [x] **Dependabot security updates**: Enable for automatic security updates

## Labels

Create the following labels for better issue/PR organization:

### Priority Labels
- `priority: critical` (red)
- `priority: high` (orange) 
- `priority: medium` (yellow)
- `priority: low` (green)

### Type Labels
- `type: bug` (red)
- `type: enhancement` (blue)
- `type: documentation` (green)
- `type: question` (purple)

### Platform Labels
- `platform: android` (blue)
- `platform: web` (green)
- `platform: both` (purple)

### Status Labels
- `status: needs-triage` (gray)
- `status: in-progress` (yellow)
- `status: blocked` (red)
- `status: ready-for-review` (green)

## Webhooks (Optional)

Set up webhooks to integrate with external services:

1. Go to **Settings** → **Webhooks**
2. Click **Add webhook**
3. Configure for your CI/CD pipeline or notification system

## Actions Permissions

1. Go to **Settings** → **Actions** → **General**
2. Set **Actions permissions** to:
   - [x] Allow all actions and reusable workflows
   - [x] Allow actions created by GitHub
   - [x] Allow actions by Marketplace verified creators

## Security Settings

### Vulnerability Alerts

1. Go to **Settings** → **Security**
2. Enable **Dependabot alerts**
3. Enable **Dependabot security updates**

### Secret Scanning

1. Go to **Settings** → **Security**
2. Enable **Secret scanning** for public repositories

## Notification Settings

Configure notifications for:
- New issues
- New pull requests
- Security alerts
- Dependency updates

## Team Management

If you have collaborators:

1. Go to **Settings** → **Manage access**
2. Add collaborators with appropriate permissions:
   - **Read**: For contributors
   - **Triage**: For issue management
   - **Write**: For direct push access (not recommended for main branch)
   - **Maintain**: For repository management
   - **Admin**: For full access

## Verification Checklist

Before making your repository public, ensure:

- [ ] Branch protection rules are configured
- [ ] Issue templates are set up
- [ ] Pull request template is configured
- [ ] CI/CD workflows are working
- [ ] Code of conduct is in place
- [ ] Contributing guidelines are clear
- [ ] Security policy is defined
- [ ] README is comprehensive
- [ ] License is appropriate
- [ ] Labels are organized
- [ ] Code owners are defined (if applicable)

## Testing the Setup

1. Create a test branch
2. Make a small change
3. Create a pull request
4. Verify that:
   - Status checks run
   - Review is required
   - Merge is blocked until approved
   - Templates work correctly

## Maintenance

Regular maintenance tasks:

- Review and update dependencies monthly
- Monitor security alerts
- Update documentation as needed
- Review and merge dependabot PRs
- Clean up old branches
- Archive resolved issues

This setup ensures your repository is secure, well-organized, and ready for community contributions while maintaining code quality and security standards.
