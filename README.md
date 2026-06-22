# Central Limit Theorem and Parameter Estimation

> Engineering Probability and Statistics – University of Tehran – Department of Electrical & Computer Engineering

![Language](https://img.shields.io/badge/Language-Python-blue) ![Notebook](https://img.shields.io/badge/Notebook-Jupyter-yellow) ![Framework](https://img.shields.io/badge/Framework-NumPy%20%7C%20SciPy%20%7C%20scikit--learn-orange) ![Status](https://img.shields.io/badge/Status-Completed-brightgreen) ![License](https://img.shields.io/badge/License-MIT-green)

## Overview

This repository contains **Central Limit Theorem and Parameter Estimation**, a Python and Jupyter Notebook implementation of numerical experiments on sampling distributions, the Central Limit Theorem, mean squared error, and normal approximation for binomial probabilities. This project was developed as the *Third Computer Assignment* for the *Engineering Probability and Statistics* course at the University of Tehran.

The project follows a complete experimental pipeline, including synthetic sample generation, theoretical moment calculation, Monte Carlo simulation, parameter estimation through **Mean Squared Error (MSE)** minimization, **Central Limit Theorem (CLT)** visualization, binomial-to-normal approximation, and final quantitative analysis.

The assignment is organized into three standardized notebooks: `Q1.ipynb` for sampling distributions and CLT behavior, `MSE.ipynb` for MSE-based parameter estimation, and `Q3.ipynb` for the binomial distribution and its normal approximation.

## Project Objectives

- ✅ Simulate sampling distributions for Poisson, exponential, and geometric random variables.
- ✅ Verify the CLT behavior of sample means for sample sizes `30`, `300`, and `3000`.
- ✅ Report empirical means, standard errors, and theoretical comparisons.
- ✅ Implement MSE-based simple and multivariate linear regression from closed-form equations.
- ✅ Analyze the binomial distribution through standardization and normal approximation.
- ✅ Compare exact binomial probabilities with local and continuity-corrected normal approximations.

## Methodology

### 1️⃣ Dataset Loading and Synthetic Sampling

The notebooks use generated random samples for the probability experiments and the built-in `scikit-learn` diabetes dataset for the MSE regression section. No external dataset download is required.

### 2️⃣ Sampling Distributions and CLT Analysis

The first notebook computes theoretical moments for Poisson, exponential, and geometric distributions, generates `1000` sample means for each requested sample size, and overlays the corresponding normal approximation based on the CLT.

### 3️⃣ MSE-Based Parameter Estimation

The MSE notebook derives and implements closed-form estimators for simple and multivariate linear regression. It also shows that the point minimizing squared distances to a set of two-dimensional observations is the coordinate-wise mean.

### 4️⃣ Binomial Normal Approximation

The binomial notebook standardizes a `Binomial(270, 0.3)` distribution, explains the difference between probability mass and density, applies the required Riemann scaling coefficient, and evaluates coin-flip probabilities using exact and normal-approximation methods.

## Repository Structure

The project is organized as follows:

```text
Central-Limit-Theorem-and-Parameter-Estimation/
├── description/          # Original assignment PDF
├── notebooks/            # Standardized Jupyter notebooks
├── .gitignore            # Git ignore rules for Python and notebook artifacts
├── LICENSE               # MIT license
├── Makefile              # Setup and notebook verification commands
├── README.md             # Project documentation
└── requirements.txt      # Python dependencies
```

## Setup & Usage

Create a virtual environment and install the required packages:

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

Launch the notebooks:

```bash
jupyter notebook notebooks
```

Alternatively, use the provided Makefile:

```bash
make install
make notebook
```

## Verification

The notebooks can be executed from top to bottom with:

```bash
make verify
```

This command executes all notebooks into a temporary verification directory under `/tmp/ca3_notebook_verify` without modifying the committed notebook files.

## Results

Key verified outputs include:

- Theoretical moments: Poisson `(mean=10, variance=10)`, exponential `(mean=2, variance=4)`, and geometric `(mean=5, variance=20)`.
- Empirical CLT behavior: sample-mean standard errors decrease according to the expected `1/sqrt(n)` pattern.
- Mixture experiment: the theoretical mixture mean is approximately `5.6667`, and the result is not well represented by one global normal distribution because the selected source distribution changes across repetitions.
- MSE regression: the one-feature diabetes regression produced an MSE of approximately `2548.0724`, while the three-feature regression produced an MSE of approximately `2064.7584` on the same held-out split.
- Binomial approximation: for `Binomial(270, 0.3)`, the standard deviation is approximately `7.5299`, and the local normal scaling coefficient is approximately `0.1328`.
- Coin-flip probabilities: `P(S=55)` is approximately `0.048474` exactly and `0.048394` by the continuity-corrected normal approximation; `P(40 ≤ S ≤ 60)` is approximately `0.964800` exactly and `0.964271` by the continuity-corrected normal approximation.

## Notes

- The original assignment statement is preserved in `description/EPS_CA3.pdf`.
- All notebooks use the required seed `576`, matching the last three digits of the student ID.
- The project uses relative paths and does not require private data files.

## Author

* **[Meraj Rastegar](https://github.com/mragetsars)**

## License

This project is licensed under the MIT License. See `LICENSE` for details.
