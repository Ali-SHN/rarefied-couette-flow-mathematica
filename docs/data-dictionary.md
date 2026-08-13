# Data dictionary

All files in `data/reference-curves` are whitespace-delimited, two-column numerical tables readable with Mathematica's `Import[path, "Table"]`.

| Files | Independent coordinate | Response | Used by |
|---|---|---|---|
| `3-1.txt`, `3-2.txt` | Knudsen number | Normalized shear stress | Low- and high-`Kn` asymptotic comparisons |
| `4-1.txt`–`4-6.txt` | Normalized transverse coordinate | Normalized velocity | Knudsen-number sweep |
| `4-7.txt`–`4-9.txt` | Normalized transverse coordinate | Normalized velocity | Oscillation-parameter sweep |
| `4-10.txt`, `4-11.txt` | Normalized coordinate/time used by the original comparison | Normalized response | Reference-case comparison data |
| `5-1.txt`, `5-2.txt` | Normalized transverse coordinate | Normalized velocity | Free-molecular cases |

The compact numeric filenames are intentionally retained because they are the identifiers referenced inside the original Mathematica cells. Descriptive notebook names and this dictionary supply the semantic layer without altering the numerical records.
