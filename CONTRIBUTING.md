# Contributing Guide

This document describes the workflow for all contributors to this repository.

## The Workflow

Every piece of work follows this cycle:

```
Open Issue → Create Branch → Work → PR → Review → Merge → Close Issue
```

### Step 1: Open an Issue

Every discrete piece of work starts with a GitHub Issue. Use the appropriate template:

- **Experiment** — Running a new experiment or modifying an existing one
- **Analysis** — Analyzing results, creating visualizations, statistical tests
- **Literature** — Reviewing a paper, summarizing related work

Fill in the **Background** (what led to this work, links to related issues) and **Strategy** (your planned approach).

### Step 2: Create a Branch

Create a branch named after the issue number and a short description:

```bash
git checkout -b 004-sentiment-baseline
```

### Step 3: Do the Work

Work on your branch. Place all files in your personal subfolder under the appropriate activity directory:

```
experiments/your-name/004_sentiment_baseline/
├── 004_sentiment_baseline.ipynb
└── data/
    └── train_subset.csv
```

**Naming convention:** Prefix all files and folders with the issue number (e.g., `004_`). This creates bidirectional traceability — from any file you can find the Issue, and from any Issue you can find the files.

### Step 4: Commit with Issue References

Reference the issue number in every commit message:

```bash
git add experiments/your-name/004_sentiment_baseline/
git commit -m "Add initial classifier notebook for #4"
git commit -m "Update feature set based on PI feedback for #4"
```

### Step 5: Post Progress on the Issue

As you work, post updates as comments on the Issue:
- Intermediate results and figures
- Questions for the PI or collaborators
- Blockers or changes in approach

This replaces conversations happening in Slack/email and creates a preserved record.

### Step 6: Update the Issue Body

When work is complete, edit the original issue body to add:
- **Results**: Key findings, figures, metrics
- **Conclusion**: What was learned, links to follow-up issues

### Step 7: Open a Pull Request

```bash
git push -u origin 004-sentiment-baseline
gh pr create --title "Add sentiment baseline experiment #4" --body "Closes #4"
```

Or use the GitHub UI. Link the PR to the Issue.

### Step 8: Review and Merge

The PI or a collaborator reviews the PR. Once approved, merge into `main` and close the issue.

---

## Data Policy

| Size | Storage Method |
|------|---------------|
| < 50 MB | Store directly in the repository |
| 50 MB - 1 GB | Use Git LFS |
| > 1 GB | Store externally, document in `data/README.md` |

## Environment

Run the reproducible environment with Docker:

```bash
docker compose up
```

This starts a Jupyter server at `http://localhost:8888` with all dependencies installed.

## Directory Structure Rules

- **Activity first**: `experiments/`, `analyses/`, not person-first
- **Person subfolders**: Each contributor works in their own subfolder to avoid merge conflicts
- **Issue-number prefixes**: All files and folders are prefixed with the issue number
- **Colocate data**: Experiment-specific data lives alongside the experiment code
