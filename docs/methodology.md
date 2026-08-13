# Methodology

## Physical configuration

The notebooks treat planar shear-driven gas flow between parallel boundaries. The upper wall supplies the steady or harmonic forcing, while rarefaction is controlled through the Knudsen number, `Kn`. Reported quantities are nondimensionalized velocity and shear stress.

## Analysis sequence

1. Construct the generalized constitutive expressions for velocity, slip, and shear stress.
2. Check the model against the small-`Kn` continuum expansion and the large-`Kn` free-molecular expansion.
3. Overlay model predictions with benchmark/DSMC curves stored as two-column tables.
4. Introduce harmonic wall motion and evaluate velocity profiles over rarefaction and oscillation-parameter sweeps.
5. Derive the collisionless free-molecular response from the linearized Boltzmann description and evaluate representative `Kn = 10` cases.

## Notebook guide

| Notebook | Purpose |
|---|---|
| `01_shear-stress-asymptotes.nb` | Defines and compares the two limiting shear-stress expressions. |
| `02_oscillatory-velocity-knudsen-sweep.nb` | Evaluates the oscillatory velocity expression over a Knudsen-number list. |
| `03a_high-knudsen-shear-comparison.nb` | Compares the generalized model with the high-`Kn` asymptote and benchmark data. |
| `03b_low-knudsen-shear-comparison.nb` | Compares the generalized model with the continuum asymptote and benchmark data. |
| `04a_velocity-profiles-knudsen-sweep.nb` | Builds normalized velocity profiles for multiple Knudsen numbers. |
| `04b_velocity-profiles-frequency-sweep.nb` | Builds normalized velocity profiles while varying the oscillation parameter. |
| `04c_velocity-profile-reference-case.nb` | Evaluates a selected reference case and overlays its comparison curve. |
| `05_free-molecular-velocity-profile.nb` | Evaluates the collisionless/free-molecular velocity profile. |

## Reproducibility note

The notebook calculations and their cached outputs are preserved. Machine-specific `SetDirectory` calls were replaced by a path assembled from `NotebookDirectory[]`, so the notebooks resolve the included tables after cloning.
