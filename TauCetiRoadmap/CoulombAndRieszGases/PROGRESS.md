# Progress log: CoulombAndRieszGases

An append-only record of what landed on the CoulombAndRieszGases roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"8b15962f5e395aeb2a478467e0e8732c06d65149","prs":[60421],"roadmap":"CoulombAndRieszGases","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
## CoulombAndRieszGases: 2026-12-15 to 2026-12-15 (`8b15962` to `414a5ac`)

The roadmap's first code is its interaction kernel. [`gasKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel.html#TauCeti.gasKernel) is `g(x) = |x|^{−s}/s` for `s ≠ 0` and `−log|x|` for `s = 0`, extended-real valued so that `g(0) = +∞` when `s ≥ 0`, together with its evaluation lemmas and the constant [`κ_s = max(1, 2^{−s−1})`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel.html#TauCeti.gasKernel.kappa), which equals `1` exactly when `s ≥ −1` (TauCeti#60421).

The same work proves the two lower bounds of §1.1. These are what make the symmetrized kernel `g(x − y) + V(x) + V(y)` bounded below and coercive under the confinement hypothesis (A2). For `s < 0` the bound is [`κ_s(g(x) + g(y)) ≤ g(x − y)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel.html#TauCeti.kappa_mul_gasKernel_add_le_gasKernel_sub), and for the logarithmic kernel it is [`min(g(x), g(y)) − log 2 ≤ g(x − y)`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/RieszGasKernel.html#TauCeti.min_gasKernel_sub_log_two_le). Nothing else from the roadmap has landed yet. There are no mutual interactions or energies, no conditional positive definiteness and no equilibrium measure, and Layer 2 has not started.
