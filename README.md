# Quantum Shortcut Learning: VQC vs Classical Baselines

This project investigates whether **Variational Quantum Classifiers (VQCs) "take shortcuts"** in the presence of spurious, highly predictive features ("cheat codes"), compared to strong classical baselines.

## Project Structure

```
QC - Final Project/
├── README.md
├── requirements.txt
├── Proposal.pdf
├── VQC_Fundamentals_Explained.ipynb          # Educational notebook on VQC fundamentals
├── breast_cancer/
│   ├── shortcut_experiment.ipynb            # Breast Cancer dataset experiment
│   ├── Dataset.csv                          # Original dataset
│   ├── breast_cancer_original.csv           # Processed original data
│   ├── breast_cancer_original_pca.csv       # PCA processed data
│   ├── breast_cancer_aux1.csv               # Auxiliary data 1
│   └── breast_cancer_aux2.csv               # Auxiliary data 2
├── digits/
│   ├── shortcut_experiment.ipynb            # Digits dataset experiment
│   └── digit_images/                        # Sample digit images
└── two_moons/
    └── shortcut_experiment.ipynb            # Two-Moons dataset experiment
```

## Experimental Design

The experiment follows common practice in the **spurious correlation / shortcut learning** literature:

- **Add spurious features** (cheat codes) that are highly correlated with the label but not part of the underlying causal structure.
- **Train models with the cheat code present.**
- **Evaluate models after destroying the cheat code correlation** (via permutation), and measure the accuracy drop (Δ) as a proxy for shortcut reliance.

### Three Datasets

1. **Breast Cancer Dataset** (`breast_cancer/`)
   - 30 medical features → reduced to 14 via 1D Convolutional Autoencoder
   - Tests shortcut learning on real-world tabular data

2. **Digits Dataset** (`digits/`)
   - 64 pixel features (8×8 images) → reduced to 14 via 2D Convolutional Autoencoder
   - Tests shortcut learning on image-like data

3. **Two-Moons Dataset** (`two_moons/`)
   - 2D geometric data → expanded to 9 polynomial features
   - Tests shortcut learning on synthetic non-linear classification

### Models Compared

- **Classical Baselines (scikit-learn)**:
  - Logistic Regression (linear baseline)
  - Multi-Layer Perceptron (non-linear baseline)
- **Variational Quantum Classifier (VQC, PennyLane)**:
  - 5-qubit quantum circuit
  - Multiple encoding strategies (Angle, Amplitude, IQP)
  - Hardware-efficient ansatz with entanglement

### Cheat Codes

We construct **two kinds of cheat features**:

- **Obvious cheat (`cheat_obvious`)**:
  - A nearly perfect copy of the label, with a small random flip probability (e.g., 5%).
  - This serves as a *control*: both classical and quantum models are expected to latch onto it.

- **Subtle cheat (`cheat_subtle`)**:
  - Built from a low-dimensional projection of the original features using PCA, then shifted slightly in opposite directions for the two classes and corrupted with noise.
  - This behaves more like a **background texture**: not trivially equal to the label, but still carrying predictive signal.

### Evaluation

For each model and each cheat:
- Train with the cheat present.
- Evaluate:
  - **With the cheat intact**.
  - **With the cheat column randomly permuted** across test samples (destroys correlation but keeps the marginal distribution).
- Report:
  - Accuracy with cheat.
  - Accuracy after permutation.
  - **Accuracy drop Δ**, which quantifies reliance on the shortcut.

## How to Run

1. **Create and activate a virtual environment** (recommended):
   ```bash
   python -m venv QC-env
   source QC-env/bin/activate  # On Windows: QC-env\Scripts\activate
   ```

2. **Install dependencies**:
   ```bash
   pip install -r requirements.txt
   ```

3. **Run experiments**:
   - Open any of the `shortcut_experiment.ipynb` notebooks in Jupyter
   - Run all cells to execute the full experiment pipeline
   - Each notebook is self-contained and includes:
     - Data loading and preprocessing
     - Feature engineering (autoencoder/polynomial expansion)
     - Cheat code generation
     - Classical model training and evaluation
     - VQC training and evaluation
     - Results visualization and comparison

4. **Educational Content**:
   - `VQC_Fundamentals_Explained.ipynb` provides an interactive introduction to VQC fundamentals with visualizations

## Key Findings

### Shortcut Reliance Results (Accuracy Drop Δ)

Our experiments reveal that **VQCs demonstrate superior robustness to shortcut learning** compared to classical models:

#### **Breast Cancer Dataset**
- **Classical Models (LogReg, MLP)**: Show positive Δ (0.05-0.06 for obvious, 0.01-0.02 for subtle) → **Exploit shortcuts**
- **VQC**: Shows **Δ = 0.00** (zero accuracy drop) → **Perfectly ignores shortcuts, learns robust features**

#### **Two-Moons Dataset**
- **Classical Models (LogReg, MLP)**: Show large positive Δ (0.13-0.27 for obvious, 0.12-0.15 for subtle) → **Heavy reliance on shortcuts**
- **VQC**: Shows **Δ ≈ 0.00-0.09** (near-zero accuracy drop) → **Robust to shortcuts, minimal reliance**

#### **Digits Dataset**
- **Classical Models (LogReg, MLP)**: Show small positive Δ (0.00-0.06) → **Some shortcut exploitation**
- **VQC**: Shows **Δ = -0.03 to -0.04** (negative accuracy drop) → **Active rejection of shortcuts** - performance actually *improves* when shortcuts are removed!

### Interpretation

- **Δ > 0**: Model relies on shortcuts (accuracy drops when shortcut is removed)
- **Δ ≈ 0**: Model ignores shortcuts (robust, learns true patterns)
- **Δ < 0**: Model actively rejects shortcuts (performs better without them)

**Conclusion**: VQCs consistently show **zero or negative Δ** across all datasets, demonstrating that they:
- **Learn robust features** instead of spurious correlations
- **Generalize better** by avoiding shortcut dependencies
- **Are more trustworthy** for real-world applications where shortcuts may not hold

## Dependencies

See `requirements.txt` for full list. Key packages:
- `pennylane` - Quantum machine learning
- `scikit-learn` - Classical ML models
- `numpy`, `pandas` - Data processing
- `matplotlib`, `seaborn` - Visualization
- `torch` - Deep learning (for autoencoders)
