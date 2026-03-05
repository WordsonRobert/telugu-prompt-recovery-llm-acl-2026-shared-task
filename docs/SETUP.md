# Setup Guide

Complete setup instructions for the Telugu Style Recovery project.

## Prerequisites

- Python 3.9+
- CUDA 11.8+ (for GPU training)
- 16GB+ RAM
- 10GB+ disk space

## Installation

### 1. Clone Repository

```bash
git clone https://github.com/wr22/telugu-style-recovery.git
cd telugu-style-recovery
```

### 2. Create Virtual Environment

```bash
# Using venv
python -m venv venv
source venv/bin/activate  # Linux/Mac
# or
venv\Scripts\activate  # Windows

# Using conda
conda create -n telugu-style python=3.9
conda activate telugu-style
```

### 3. Install Dependencies

```bash
# Install PyTorch (choose based on your CUDA version)
# For CUDA 11.8:
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu118

# Install other requirements
pip install -r requirements.txt
```

### 4. Verify Installation

```bash
python -c "import torch; print(f'PyTorch {torch.__version__}')"
python -c "import transformers; print(f'Transformers {transformers.__version__}')"
python -c "import torch; print(f'CUDA available: {torch.cuda.is_available()}')"
```

Expected output:
```
PyTorch 2.0.0+cu118
Transformers 4.35.0
CUDA available: True
```

## Configuration

### 1. Environment Variables

Create `.env` file:

```bash
# Model configuration
MODEL_NAME=google/muril-base-cased
MAX_LENGTH=256
BATCH_SIZE=16
LEARNING_RATE=2e-5

# Training
EPOCHS=5
EARLY_STOPPING_PATIENCE=3
WARMUP_STEPS=100

# Paths
DATA_DIR=./data
OUTPUT_DIR=./outputs
CHECKPOINT_DIR=./checkpoints

# Weights & Biases (optional)
WANDB_PROJECT=telugu-style-recovery
WANDB_ENTITY=your-username
```

### 2. Download Data

Follow instructions in [data/README.md](../data/README.md) to obtain the dataset.

### 3. Download Pre-trained Model

The model will auto-download on first run. To pre-cache:

```bash
python -c "from transformers import AutoModel; AutoModel.from_pretrained('google/muril-base-cased')"
```

## Directory Structure

After setup, your directory should look like:

```
telugu-style-recovery/
├── data/
│   ├── train/
│   │   └── PR_train.xlsx
│   ├── val/
│   │   └── PR_val.xlsx
│   └── test/
│       └── PR_test.xlsx
├── checkpoints/  # Created during training
├── outputs/      # Created during evaluation
└── venv/         # Virtual environment
```

## Testing Setup

Run a quick test to ensure everything works:

```bash
python src/train.py --test-setup
```

This will:
- ✅ Check CUDA availability
- ✅ Load a sample batch
- ✅ Initialize model
- ✅ Run one forward pass
- ✅ Verify all components

## Troubleshooting

### CUDA Out of Memory

Reduce batch size in config:
```bash
export BATCH_SIZE=8  # or even 4
```

### Slow Training

Enable mixed precision:
```bash
export USE_FP16=true
```

### Import Errors

Reinstall dependencies:
```bash
pip install --upgrade -r requirements.txt
```

### Model Download Issues

Manually download model:
```bash
git lfs install
git clone https://huggingface.co/google/muril-base-cased
```

## Next Steps

- [Training Guide](TRAINING.md) - How to train the model
- [Evaluation Guide](EVALUATION.md) - How to evaluate and analyze results
- [API Documentation](API.md) - Code API reference

## Support

For issues:
- GitHub Issues: https://github.com/wr22/telugu-style-recovery/issues
- Email: wr24ms190@iiserkol.ac.in
