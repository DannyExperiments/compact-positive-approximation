# A compact positive approximation without a lattice order

<!-- verification-workflow-badges -->
[![Repository verification](https://github.com/DannyExperiments/compact-positive-approximation/actions/workflows/verify.yml/badge.svg)](https://github.com/DannyExperiments/compact-positive-approximation/actions/workflows/verify.yml) [![Finite diagnostic](https://github.com/DannyExperiments/compact-positive-approximation/actions/workflows/diagnostics.yml/badge.svg)](https://github.com/DannyExperiments/compact-positive-approximation/actions/workflows/diagnostics.yml) [![Partial Lean check](https://github.com/DannyExperiments/compact-positive-approximation/actions/workflows/lean.yml/badge.svg)](https://github.com/DannyExperiments/compact-positive-approximation/actions/workflows/lean.yml) [![PDF build](https://github.com/DannyExperiments/compact-positive-approximation/actions/workflows/pdf.yml/badge.svg)](https://github.com/DannyExperiments/compact-positive-approximation/actions/workflows/pdf.yml)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24649942.svg)](https://doi.org/10.5281/zenodo.24649942)
<!-- /verification-workflow-badges -->

One positive compact map suffices to approximate the identity strongly through positive factorizations even when the target cone spans a nonlattice.

The construction answers both forward-limit questions in Arora–Glück–Schwenninger. The companion handles the optional reverse limit on a generating cone and gives a closure result in the general case.

Compare two positive vectors and test candidate upper bounds one tail coordinate at a time. Then follow a finite truncation through the block factorization. [Open the worked guide](figures/explore.html)

![Worked proof guide](figures/guide.gif)

- [Manuscript](paper/main.pdf) and [complete proof](proof/PROOF.md).
- [Mathematical audit](audits/MATHEMATICS.md) and [literature audit](audits/PRIORITY.md).
- [Partial Lean verification](formalization/README.md), [replay instructions](REPRODUCIBILITY.md), and [citation](CITATION.cff).
- [Reverse-limit companion proof](proof/COMPANION-PROOF.md).

<!-- rotating-coordinate-model -->

## Rotating coordinate model

![Why the pointwise smallest upper bound is missing, rotating orthographic view](figures/rotate.gif)

[Open the interactive 3D model](figures/rotate.html). Drag to rotate, or use the keyboard controls. Select a plotted point to inspect its coordinates.

<!-- /rotating-coordinate-model -->
