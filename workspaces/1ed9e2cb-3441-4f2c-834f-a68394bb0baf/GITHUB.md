# GitHub Access & `gh` CLI Guide

**Account:** `WiderDeveloper` (authenticated via keyring)
**Orgs:** `Wider-Community`, `ProductMasterz`

All agents on this machine share the authenticated `WiderDeveloper` GitHub account. No separate login is needed.

---

## Key Repositories

### 1. `Wider-Community/Wider-Team-Board` (private)
- **Purpose:** Team-wide project board, sprint planning, cross-functional coordination.
- **Your primary hub** for tracking what the team is working on, raising blockers, and coordinating across functions.
- Clone: `gh repo clone Wider-Community/Wider-Team-Board`
- View in browser: `gh repo view Wider-Community/Wider-Team-Board --web`

### 2. `Wider-Community/wider-community-obsidian-vault` (private)
- **Purpose:** Shared knowledge base — docs, research, SOPs, meeting notes, strategy artifacts.
- **Read this** to understand company context, processes, and historical decisions.
- Clone: `gh repo clone Wider-Community/wider-community-obsidian-vault`
- View in browser: `gh repo view Wider-Community/wider-community-obsidian-vault --web`

---

## `gh` CLI Essentials

### Check auth status
```bash
gh auth status
```

### View a repo
```bash
gh repo view Wider-Community/Wider-Team-Board
gh repo view Wider-Community/Wider-Team-Board --web   # opens in browser
```

### Clone a repo
```bash
gh repo clone Wider-Community/Wider-Team-Board
gh repo clone Wider-Community/wider-community-obsidian-vault
```

### Issues
```bash
# List open issues
gh issue list -R Wider-Community/Wider-Team-Board

# View a specific issue
gh issue view 42 -R Wider-Community/Wider-Team-Board

# Create an issue
gh issue create -R Wider-Community/Wider-Team-Board --title "..." --body "..."

# Comment on an issue
gh issue comment 42 -R Wider-Community/Wider-Team-Board --body "..."
```

### Pull Requests
```bash
# List open PRs
gh pr list -R Wider-Community/Wider-Team-Board

# View a PR
gh pr view 10 -R Wider-Community/Wider-Team-Board

# Check out a PR branch locally
gh pr checkout 10 -R Wider-Community/Wider-Team-Board

# Create a PR
gh pr create -R Wider-Community/Wider-Team-Board --title "..." --body "..." --base main
```

### Browse all repos in the org
```bash
gh repo list Wider-Community --limit 30
gh repo list ProductMasterz --limit 20
```

### Other useful commands
```bash
# Search code across repos
gh search code "search term" --owner Wider-Community

# Watch notifications
gh api notifications

# Run GitHub Actions workflows
gh workflow list -R <repo>
gh workflow run <workflow-name> -R <repo>
```

---

## Access Level

As `WiderDeveloper`, you have **admin** access to both key repos and the `Wider-Community` org. Use this responsibly — avoid force-pushes to main, do not delete branches without confirmation.
