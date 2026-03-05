# ACL 2026 Paper

This directory contains the LaTeX source and compiled PDF for our ACL 2026 workshop paper.

## Files

- `telugu_acl_2026.tex` - Main LaTeX source file
- `telugu_acl_2026.pdf` - Compiled PDF (final submission)
- `figures/` - All figures used in the paper
  - `architecture_diagram.png` - Two-Stream architecture
  - `confusion_matrix.png` - Error analysis confusion matrix
  - `f1_scores.png` - Per-class F1 score visualization

## Compiling the Paper

### Prerequisites

```bash
# Ubuntu/Debian
sudo apt-get install texlive-full

# macOS (using MacTeX)
brew install --cask mactex

# Windows (using MiKTeX)
# Download from https://miktex.org/download
```

### Compile

```bash
cd paper/
pdflatex telugu_acl_2026.tex
pdflatex telugu_acl_2026.tex  # Run twice for references
```

Or use latexmk for automatic compilation:

```bash
latexmk -pdf telugu_acl_2026.tex
```

## Paper Structure

- **Abstract** - Overview and key results
- **Section 1: Introduction** - Motivation and problem setup
- **Section 2: Related Works** - Prior work on Telugu NLP and two-stream models
- **Section 3: Data Preparation** - Dataset and preprocessing
- **Section 4: Methodology** - Two-Stream Cross-Attention architecture
- **Section 5: Results and Discussion** - Experimental results and error analysis
- **Section 6: Conclusion** - Summary and future work

## Citation

```bibtex
@inproceedings{arivudainambi2026telugu,
  title={Telugu Prompt-Style Recovery: A Two-Stream Cross-Attention Approach},
  author={Arivudainambi, Savith and Robert, Wordson and Mahibha, C. Jerin and Patnaik, Shrey},
  booktitle={Proceedings of the DravidianLangTech Workshop @ ACL 2026},
  year={2026}
}
```

## Page Count

**Final: 4 pages** (excluding references)

## Figures

All figures are generated from the error analysis scripts in `scripts/` and model outputs in `results/`.

To regenerate figures:

```bash
python scripts/generate_error_analysis.py --predictions results/predictions/submission_twostream_final.csv --output paper/figures/
```
