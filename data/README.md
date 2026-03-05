# Dataset

This directory contains the Telugu Prompt-Style Recovery dataset from the DravidianLangTech @ ACL 2026 shared task.

## Dataset Statistics

| Split | Samples | Styles |
|-------|---------|--------|
| Train | TBD | 9 |
| Val | TBD | 9 |
| Test | 301 | 9 |

## Style Categories

1. **Authoritative** - Commanding, directive tone
2. **Formal** - Professional, neutral register
3. **Humorous** - Lighthearted, comedic intent
4. **Informal** - Casual, conversational
5. **Inspiring** - Motivational, uplifting
6. **Optimistic** - Positive outlook
7. **Persuasive** - Convincing, argumentative
8. **Pessimistic** - Negative, downtrodden
9. **Serious** - Grave, weighty tone

## Data Format

### Input Format

Each sample contains:
- `ID` - Unique identifier
- `Original_Text` - Telugu text in original style
- `Changed_Text` - Same text rewritten in different style
- `Style` - Target style label (0-8)

### Example

```json
{
  "ID": "001",
  "Original_Text": "మీరు ఈ పని చేయాలి",
  "Changed_Text": "మీరు ఈ పని చేయడం మంచిది",
  "Style": "Persuasive"
}
```

## Data Files

```
data/
├── train/
│   ├── PR_train.xlsx  # Training data
│   └── README.txt
├── val/
│   ├── PR_val.xlsx    # Validation data
│   └── README.txt
└── test/
    ├── PR_test_labels.xlsx.ods  # Test labels
    └── PR_test.xlsx             # Test inputs
```

## Download Instructions

**Note:** The dataset is provided by the DravidianLangTech @ ACL 2026 organizers.

If you have permission to access the data:

1. Download from the official shared task website
2. Place files in the appropriate directories (train/val/test)
3. Run preprocessing:
   ```bash
   python scripts/preprocess_data.py
   ```

## Data License

The dataset is subject to the terms and conditions set by the DravidianLangTech @ ACL 2026 organizers. Please contact the organizers for access and usage rights.

## Citation

If you use this dataset, please cite:

```bibtex
@misc{dravidian2026telugu,
  title={Telugu Prompt-Style Recovery Shared Task},
  author={DravidianLangTech Organizers},
  year={2026},
  note={DravidianLangTech Workshop @ ACL 2026}
}
```

## Preprocessing

Our preprocessing pipeline:

1. **Tokenization:** google/muril-base-cased tokenizer
2. **Max Length:** 256 tokens (based on locality analysis)
3. **Truncation:** First 256 tokens (65% of style cues)
4. **Special Handling:** For missing original text, use changed text for both streams

See `src/utils.py` for implementation details.
