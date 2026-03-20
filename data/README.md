# Shared Data

This directory contains datasets shared across experiments and analyses.

## Datasets

### corpus_x — Sample Conversational Utterances

- **Source:** Synthetic demo data
- **Format:** CSV with columns: `id`, `utterance`, `style`, `speaker`
- **Size:** < 1 KB (demo)
- **Usage:** Baseline classification experiments

### corpus_y — Sample Dialogues

- **Source:** Synthetic demo data
- **Format:** CSV with columns: `dialogue_id`, `turn`, `speaker`, `utterance`, `style`
- **Size:** < 1 KB (demo)
- **Usage:** Multi-turn dialogue analysis

## Data Policy

| Size | Storage |
|------|---------|
| < 50 MB | Stored directly in this repository |
| 50 MB - 1 GB | Git LFS |
| > 1 GB | External storage — document access instructions here |
