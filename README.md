# Rarefied Couette Flow Across Knudsen Regimes

<p align="center">
  <em>Wolfram Mathematica models for steady, oscillatory, and free-molecular shear-driven microflows</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Wolfram_Mathematica-11.1%2B-DD1100?logo=wolfram&logoColor=white" alt="Wolfram Mathematica 11.1+">
  <img src="https://img.shields.io/badge/domain-rarefied--gas_dynamics-17324D" alt="Rarefied-gas dynamics">
  <img src="https://img.shields.io/badge/status-reproducible-159957" alt="Reproducible">
</p>

<p align="center">
  <img src="docs/figures/generalized-couette-vs-dsmc.jpeg" width="68%" alt="Generalized Couette-flow velocity profiles compared with DSMC data at three Knudsen numbers">
</p>

<p align="center"><sub>Project-report result: generalized Couette-flow profiles compared with DSMC data at Kn = 0.23, 2.3, and 11.3.</sub></p>

## Overview

This repository is a compact Mathematica study of planar Couette flow from the slip and transition regimes to the free-molecular limit. It combines analytical models, parameter sweeps, benchmark curves, and collisionless-Boltzmann calculations to examine how normalized velocity and shear stress change with Knudsen number and oscillation parameter.

The work was developed for a graduate micro/nanofluidics Project‑Q and is organized here as an executable sequence rather than as a collection of generically named files.

## What is investigated

| Study | Physical question | Repository entry point |
|---|---|---|
| Generalized Couette flow | How well does a generalized velocity/slip model follow DSMC behavior as rarefaction increases? | [`data/reference-curves`](data/reference-curves) |
| Asymptotic shear stress | Does the model recover the continuum and free-molecular limits? | [`03a_high-knudsen-shear-comparison.nb`](notebooks/03a_high-knudsen-shear-comparison.nb), [`03b_low-knudsen-shear-comparison.nb`](notebooks/03b_low-knudsen-shear-comparison.nb) |
| Oscillatory Couette flow | How do the velocity and shear response vary with `Kn` and the oscillation parameter? | [`02_oscillatory-velocity-knudsen-sweep.nb`](notebooks/02_oscillatory-velocity-knudsen-sweep.nb), notebooks `04a`–`04c` |
| Free-molecular response | What profile follows from the collisionless Boltzmann equation for a harmonically driven wall? | [`05_free-molecular-velocity-profile.nb`](notebooks/05_free-molecular-velocity-profile.nb) |

The original assignment also includes comparisons at `Kn = 0.23`, `2.3`, and `11.3`, a dimensionless slip-length study, transient shear-stress evaluation, and free-molecular cases at `Kn = 10` with oscillation parameters `1` and `2.5`.

## Selected results from the project report

<p align="center">
  <img src="docs/figures/slip-length-vs-dsmc.jpeg" width="49%" alt="Dimensionless slip length from the generalized model and DSMC data">
  <img src="docs/figures/free-molecular-velocity.png" width="49%" alt="Normalized free-molecular velocity amplitude across the channel">
</p>

These are the original result figures embedded in the project report; no synthetic repository graphics are used.

## Repository structure

```text
.
├── notebooks/                  # Ordered Mathematica analyses
├── data/reference-curves/      # Two-column benchmark/result tables
├── docs/
│   ├── data-dictionary.md
│   ├── methodology.md
│   └── figures/
├── CITATION.cff
└── README.md
```

The notebooks use paths relative to `NotebookDirectory[]`; no user-specific directory is required.

## Reproduce the analysis

1. Clone this repository and preserve its directory structure.
2. Open the notebooks in Wolfram Mathematica 11.1 or a newer compatible release.
3. Evaluate notebooks in filename order. The numbered names follow the analytical progression.
4. For the comparison notebooks, confirm that `data/reference-curves` remains adjacent to `notebooks`.
Cached notebook outputs are retained so the principal results remain inspectable before reevaluation.

## Skills demonstrated

- Wolfram Language and Mathematica notebook development
- Symbolic manipulation of continuum and kinetic-flow expressions
- Rarefied-gas dynamics, Knudsen-number scaling, and slip-flow modeling
- Collisionless Boltzmann analysis and inverse-Laplace reasoning
- DSMC/analytical comparison and asymptotic model checking
- Parametric visualization of normalized velocity and shear stress
- Reproducible scientific-data organization

## Scientific reference

The formulation follows the shear-driven gas-flow framework discussed in:

G. E. Karniadakis, A. Beskok, and N. Aluru, *Microflows and Nanoflows: Fundamentals and Simulation*, Springer, 2005. [https://doi.org/10.1007/0-387-28676-4](https://doi.org/10.1007/0-387-28676-4)

## Citation

If this repository supports your work, cite it using the metadata in [`CITATION.cff`](CITATION.cff). GitHub also exposes this metadata through its **Cite this repository** control.

## Author

Ali Sharifian
