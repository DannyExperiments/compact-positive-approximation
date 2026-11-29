# Partial Lean verification

The Lean lemmas over the rationals verify positivity of average completion, the coordinate obstruction from a local upper bound, and the incompatibility with the target tail average. The mathematical proofs handle the real sequence spaces, the operator limits, and the reverse-limit closure theorem.

From this directory run:

    lake build
    lean -DwarningAsError=true Approximation.lean
