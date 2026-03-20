# Conversational Styles

Research project investigating conversational styles in natural language processing.

**MAGICS Lab** | [CONTRIBUTING Guide](CONTRIBUTING.md)

## Project Overview

This repository contains all materials related to the Conversational Styles research project, including experiments, analyses, data, manuscripts, and presentations.

## Quick Start

### 1. Clone the repository

```bash
git clone https://github.com/YOUR-ORG/conversational-styles.git
cd conversational-styles
```

### 2. Start the environment

```bash
docker compose up
```

This launches a Jupyter notebook server at `http://localhost:8888`. The project directory is mounted as a volume, so your changes persist.

### 3. Read the workflow guide

See [CONTRIBUTING.md](CONTRIBUTING.md) for the full workflow: Issue -> Branch -> Work -> PR -> Merge.

## Repository Structure

```
conversational-styles/
├── README.md                  # This file
├── CONTRIBUTING.md            # Workflow guide
├── Dockerfile                 # Reproducible environment
├── docker-compose.yml
├── .github/ISSUE_TEMPLATE/    # Standardized issue templates
│   ├── experiment.md
│   ├── analysis.md
│   └── literature.md
├── data/                      # Shared datasets
│   ├── corpus_x/
│   └── corpus_y/
├── experiments/               # Experiment logs and code
│   ├── dain/
│   └── researcher_b/
├── analyses/                  # Analysis code and results
│   ├── dain/
│   └── researcher_b/
├── manuscripts/               # Paper drafts and submissions
├── presentations/             # Slide decks and talk materials
└── grants/                    # Grant proposals and materials
```

**Organization:** Activity first, then contributor. Navigate by *what* (experiments, analyses) not *who*.

## Data Policy

- Files **< 50 MB**: Store directly in the repository
- Files **50 MB - 1 GB**: Use [Git LFS](https://git-lfs.github.com/)
- Files **> 1 GB**: Store externally, document access in `data/README.md`

---

## Practice Workflows

Use this section to walk through the proposed workflow for both roles.

### Admin Practice

1. **Initialize and push**: `git init && git remote add origin <url> && git push -u origin main`
2. **Set up branch protection**: Go to Settings > Branches > Add rule for `main`. Require pull request reviews before merging.
3. **Create labels**: In the Issues tab, create labels:
   - `experiment` (blue), `analysis` (green), `literature` (purple)
   - `in-progress` (yellow), `completed` (gray), `blocked` (red)
4. **Create a Project Board**: Go to Projects > New Project. Add columns: Backlog, In Progress, In Review, Done.
5. **Review and merge a PR**: When a contributor opens a PR, review the changes, leave comments, and merge.
6. **Reassign an issue**: If a researcher leaves mid-issue, reassign the issue to another team member.

### Contributor Practice

1. **Clone and start environment**: `git clone <url> && cd conversational-styles && docker compose up`
2. **Open an Issue**: Go to Issues > New Issue > Select a template (experiment, analysis, or literature). Fill in Background and Strategy.
3. **Create a branch**: `git checkout -b 004-your-experiment-name`
4. **Do your work**: Add files to your subfolder, prefix with the issue number: `experiments/your-name/004_experiment_name/004_notebook.ipynb`
5. **Commit with issue references**: `git commit -m "Add baseline features for #4"`
6. **Post progress**: Add comments to the Issue with intermediate results, questions, and figures.
7. **Open a PR**: `gh pr create --title "Add baseline experiment #4" --body "Closes #4"` or use the GitHub UI.
8. **Update the Issue**: Edit the issue body to add Results and Conclusion sections before merging.
