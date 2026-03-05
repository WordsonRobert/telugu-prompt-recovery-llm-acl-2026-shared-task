# Telugu Prompt-Style Recovery: Two-Stream Cross-Attention

[![ACL 2026](https://img.shields.io/badge/ACL-2026-blue.svg)](https://aclanthology.org/)
[![Competition](https://img.shields.io/badge/Rank-2%2F13-gold.svg)](https://github.com/wr22/telugu-style-recovery)
[![F1 Score](https://img.shields.io/badge/F1-0.2588-green.svg)](https://github.com/wr22/telugu-style-recovery)
[![License](https://img.shields.io/badge/License-MIT-red.svg)](LICENSE)

**🏆 2nd Place** in Telugu Prompt-Style Recovery Shared Task at DravidianLangTech @ ACL 2026

---

## 📋 Overview

This repository contains the code, data, and paper for our **Two-Stream Cross-Attention** approach to Telugu style classification. Our system achieved **F1 = 0.2588** on the test set, securing **2nd place out of 13 teams** in the shared task.

### Key Innovation
We model style as a **relational transformation** rather than an absolute property by using cross-attention between original and style-shifted Telugu text.

---

## 🎯 Results

| Metric | Value |
|--------|-------|
| **Test F1 (Macro)** | **0.2588** |
| **Test Accuracy** | 26.91% |
| **Competition Rank** | **2 / 13** |
| **Gap to 1st Place** | 0.04 F1 |

### Per-Class Performance

| Style | Precision | Recall | F1 |
|-------|-----------|--------|-----|
| Optimistic | 0.34 | 0.36 | **0.35** |
| Informal | 0.27 | 0.43 | **0.33** |
| Pessimistic | 0.30 | 0.36 | **0.33** |
| Persuasive | 0.24 | 0.43 | 0.31 |
| Humorous | 0.35 | 0.26 | 0.30 |
| Formal | 0.20 | 0.39 | 0.27 |
| Inspiring | 0.33 | 0.11 | 0.16 |
| Authoritative | 0.33 | 0.10 | 0.15 |
| Serious | 0.27 | 0.09 | **0.13** |

---

## 🏗️ Architecture

![Architecture](paper/figures/architecture_diagram.png)

Our **Two-Stream Cross-Attention Classifier** processes both original and style-changed text through a shared MuRIL encoder, then uses cross-attention to capture stylistic differences.

**Key Components:**
- 🔹 Shared MuRIL encoder (google/muril-base-cased)
- 🔹 Cross-attention mechanism (changed text queries original text)
- 🔹 Residual connections + Layer Normalization
- 🔹 Linear classifier (9-way classification)

---

## 📂 Repository Structure

```
telugu-style-recovery/
├── README.md                          # This file
├── LICENSE                            # MIT License
├── requirements.txt                   # Python dependencies
├── .gitignore                         # Git ignore rules
│
├── paper/                             # ACL 2026 Paper
│   ├── telugu_acl_2026.tex           # LaTeX source
│   ├── telugu_acl_2026.pdf           # Compiled paper
│   ├── figures/                       # Figures for paper
│   │   ├── architecture_diagram.png
│   │   ├── confusion_matrix.png
│   │   └── f1_scores.png
│   └── README.md                      # Paper compilation guide
│
├── src/                               # Source code
│   ├── model.py                       # Two-Stream model implementation
│   ├── train.py                       # Training script
│   ├── evaluate.py                    # Evaluation script
│   ├── config.py                      # Configuration
│   └── utils.py                       # Utility functions
│
├── data/                              # Dataset (if shareable)
│   ├── README.md                      # Data description
│   ├── train/                         # Training data
│   ├── val/                           # Validation data
│   └── test/                          # Test data (if allowed)
│
├── results/                           # Experimental results
│   ├── predictions/                   # Model predictions
│   │   └── submission_twostream_final.csv
│   ├── analysis/                      # Error analysis
│   │   ├── confusion_matrix.png
│   │   ├── f1_scores.png
│   │   └── error_analysis.txt
│   └── metrics/                       # Performance metrics
│       └── test_metrics.json
│
├── notebooks/                         # Jupyter notebooks
│   ├── 01_data_exploration.ipynb     # Data analysis
│   ├── 02_error_analysis.ipynb       # Error analysis
│   └── 03_visualizations.ipynb       # Result visualizations
│
├── scripts/                           # Utility scripts
│   ├── generate_error_analysis.py    # Error analysis generation
│   └── create_submission.py          # Create submission file
│
└── docs/                              # Documentation
    ├── SETUP.md                       # Setup instructions
    ├── TRAINING.md                    # Training guide
    ├── EVALUATION.md                  # Evaluation guide
    └── API.md                         # Code API documentation
```

---

## 🚀 Quick Start

### 1. Clone Repository
```bash
git clone https://github.com/wr22/telugu-style-recovery.git
cd telugu-style-recovery
```

### 2. Install Dependencies
```bash
pip install -r requirements.txt
```

### 3. Download Data
```bash
# Follow instructions in data/README.md
python scripts/download_data.py
```

### 4. Train Model
```bash
python src/train.py --config configs/two_stream.yaml
```

### 5. Evaluate
```bash
python src/evaluate.py --checkpoint checkpoints/best_model.pt
```

---

## 📊 Key Findings

### ✅ What Worked

1. **Locality Hypothesis:** 65% of stylistic cues appear in first 256 tokens
2. **Cross-Attention:** Modeling style as transformation vs. absolute property
3. **Shared Encoder:** MuRIL captures Telugu morphological nuances

### ❌ Challenges

1. **Semantic Overlap:** Formal/Authoritative/Serious confusion (41 errors)
2. **Class Imbalance:** Formal overpredicted (75 pred vs 38 true)
3. **Subtle Tonal Differences:** Serious style struggled (F1=0.13)

---

## 📖 Citation

If you use this work, please cite:

```bibtex
@inproceedings{arivudainambi2026telugu,
  title={Telugu Prompt-Style Recovery: A Two-Stream Cross-Attention Approach},
  author={Arivudainambi, Savith and Robert, Wordson and Mahibha, C. Jerin and Patnaik, Shrey},
  booktitle={Proceedings of the DravidianLangTech Workshop @ ACL 2026},
  year={2026}
}
```

---

## 👥 Team

- **Savith Arivudainambi** - IISER Kolkata ([sa24ms140@iiserkol.ac.in](mailto:sa24ms140@iiserkol.ac.in))
- **Wordson Robert** - IISER Kolkata ([wr24ms190@iiserkol.ac.in](mailto:wr24ms190@iiserkol.ac.in))
- **C. Jerin Mahibha** - Meenakshi Sundararajan Engineering College ([jerinmahibha@gmail.com](mailto:jerinmahibha@gmail.com))
- **Shrey Patnaik** - IISER Kolkata ([sp24ms174@iiserkol.ac.in](mailto:sp24ms174@iiserkol.ac.in))

---

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- DravidianLangTech @ ACL 2026 organizers
- Google AI Language for MuRIL model
- IISER Kolkata and Meenakshi Sundararajan Engineering College

---

## 📧 Contact

For questions or collaborations:
- Email: wr24ms190@iiserkol.ac.in
- GitHub Issues: [Create an issue](https://github.com/wr22/telugu-style-recovery/issues)

---

**⭐ Star this repo if you found it helpful!**
