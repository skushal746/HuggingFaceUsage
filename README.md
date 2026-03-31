# HuggingFaceUsage

A comprehensive repository for exploring and experimenting with Hugging Face Transformers, focusing on text generation, tokenization, and advanced sampling techniques.

## 🚀 Features

- **Text Generation**: Hands-on experiments with GPT-2 and other causal language models.
- **Deep Dive into Tokenization**: Visualizing how models break down words (e.g., `homoscedasticity`, `antidisestablishmentarianism`) into subword tokens.
- **Logits & Probabilities**: Practical explanation and extraction of raw model outputs (logits).
- **Sampling Strategies**: Implementation and comparison of various decoding methods:
  - Greedy Decoding
  - Top-K Sampling
  - Top-P (Nucleus) Sampling
  - Temperature Scaling
  - Random Sampling
- **Sentiment Analysis**: (Experimental) Understanding model behavior on different text lengths.

## 🛠️ Setup & Installation

This project uses `uv` for high-speed package management and virtual environment handling.

### 1. Initialize the Environment
We provide a helper script to automate the setup:

```bash
source setup_uv.sh
```

**What the script does:**
- Checks if `uv` is installed.
- Creates a local `.venv` if it doesn't exist.
- Installs all dependencies from `requirements.txt`.
- Automatically activates the environment in your current shell.

### 2. Manual Activation
If you've already run the setup once, you can activate the environment manually:
```bash
source .venv/bin/activate
```

## 📂 Project Structure

- `Transformer_HuggingFace.ipynb`: The core notebook containing all the experiments and interactive code.
- `setup_uv.sh`: The automated bash script for environment initialization.
- `requirements.txt`: List of necessary libraries (transformers, torch, datasets, etc.).
- `main.py`: A simple boilerplate entry point for the project.

## 📖 Key Concepts Explored

### Tokenization
Understanding that models don't see "words" but "tokens". For example, the word `unbelivable` is broken into `un`, `bel`, and `ivable`.

### Logits to Predictions
The raw output of a model is a set of **logits**. Applying a `softmax` converts these into a probability distribution, and `argmax` picks the most likely next token.

---
*Created as part of an exploration into modern Natural Language Processing.*
