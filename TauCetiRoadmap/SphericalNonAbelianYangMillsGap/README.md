# Roadmap: Dimensionless mass constant and tight-binding velocity threshold

**Summary.** This roadmap plans the formalization of the dimensionless mass-gap constant `C_M(d)` arising from the finite-chain tight-binding dispersion, its Szegő asymptotic limit `π² / 3 - 3`, the Lieb–Robinson / Mandelstam–Tamm group-velocity threshold on a `d`-site open chain, and the cancellation of the lattice spacing `a` in the elementary quantum step time `τ_step`.

Layer 1 defines the open-chain dispersion angle `θ(d) = π / (d + 1)`, the coherence constant squared `CoherenceConstantSq d`, the dimensionless mass constant `C_M(d) = CoherenceConstantSq d - 1`, and the Szegő asymptotic bound `szegoBound = π² / 3 - 3`, proving strict positivity `0 < C_M(4)` at `d = 4` (`C_M(4) = (94 - 42√5) / 5`) and `C_M(4) < szegoBound`.

Layer 2 defines the maximal group-velocity bound `maxCurrent t a N = 2 |a * t| cos(π / (N + 1))` and elementary quantum step time `tau_step t N = 1 / (2 |t| cos(π / (N + 1)))`, proving lattice-spacing cancellation `a / maxCurrent t a N = tau_step t N` for `t ≠ 0`, `a > 0`, strict positivity `0 < tau_step t N` for `N ≥ 2`, and the golden-ratio identity `maxCurrent t a 4 = φ * |a * t|` at `N = 4` (the upper endpoint of the tight-binding velocity band `(threshold, maxCurrent]` established in PhyslibAlpha).

Layer 3 connects `tau_step` to the Mandelstam–Tamm energy-time cost `MandelstamTammEnergyCost ħ τ = ħ / (2 * τ)` and the hopping energy gap `hoppingEnergyGap ħ t N = ħ |t| cos(π / (N + 1))`, proving `MandelstamTammEnergyCost ħ (tau_step t N) = hoppingEnergyGap ħ t N` for `t ≠ 0` and `N ≥ 2`.

## Conventions

- **Chain size and angle.** For `d : ℕ`, `Nreal d = (d : ℝ) + 1` and `theta d = Real.pi / Nreal d`.
- **Coherence constant.** `CoherenceConstantSq d` is the normalized coherence ratio on the `d`-site open tight-binding chain, and `C_M d = CoherenceConstantSq d - 1` is the dimensionless mass constant; `szegoBound = Real.pi ^ 2 / 3 - 3`.
- **Tight-binding kinematics.** For hopping `t : ℝ`, lattice spacing `a : ℝ`, and `N : ℕ` sites, `maxCurrent t a N = 2 * |a * t| * Real.cos (Real.pi / (N + 1))` and `tau_step t N = 1 / (2 * |t| * Real.cos (Real.pi / (N + 1)))`.

## Layer 1: Coherence constant and Szegő asymptotic bound

1. **Closed form at `d = 4` (`C_M_four_eq`).** Define `C_M d` and `C_M_four = (94 - 42 * Real.sqrt 5) / 5` and prove `C_M 4 = C_M_four`.
2. **Strict positivity (`C_M_four_pos`).** Prove `0 < C_M_four` (strictly positive dimensionless mass constant at `d = 4`).
3. **Szegő upper bound (`C_M_four_lt_szego`).** Prove `C_M_four < Real.pi ^ 2 / 3 - 3`.

## Layer 2: Tight-binding velocity bound and lattice-spacing cancellation

1. **Lattice-spacing cancellation (`tau_step_cancels_lattice_spacing`).** Prove `a / maxCurrent t a N = tau_step t N` for `t ≠ 0` and `0 < a`.
2. **Positivity of the step time (`tau_step_pos`).** Prove `0 < tau_step t N` for `t ≠ 0` and `2 ≤ N`.
3. **Golden-ratio endpoint at `N = 4` (`maxCurrent_four_eq`).** Prove `maxCurrent t a 4 = ((1 + Real.sqrt 5) / 2) * |a * t|`, matching the upper endpoint of the tight-binding velocity band `(threshold, maxCurrent]`.

## Layer 3: Mandelstam–Tamm energy-time identity

1. **Hopping energy gap (`hopping_energy_gap_eq_mandelstam_tamm`).** Prove `MandelstamTammEnergyCost ħ (tau_step t N) = hoppingEnergyGap ħ t N` for `t ≠ 0` and `2 ≤ N`.
2. **Check.** Verify that at `N = 2`, `cos(π / 3) = 1 / 2`, so `maxCurrent t a 2 = |a * t|` and `tau_step t 2 = 1 / |t|`.

## Scope and ownership

- This roadmap owns the dimensionless coherence/mass constant `C_M`, its Szegő bound, and the elementary tight-binding group-velocity / step-time identities on `Mathlib`.
- Full tight-binding chain Hamiltonians, current expectation values, and the Mandelstam–Tamm operator inequality `|⟨J⟩| ≤ 2 ΔH ΔX` are formalized in `Physlib.CondensedMatter.TightBindingChain` (PhyslibAlpha PRs #1711, #1745, #1746, #2122).

## References

- N. W. Ashcroft and N. D. Mermin, *Solid State Physics*, Holt, Rinehart and Winston (1976), Ch. 10 (Tight-binding method and band group velocity).
- E. H. Lieb and D. W. Robinson, *The finite group velocity of quantum spin systems*, Commun. Math. Phys. 28 (1972), 251–257.
- L. Mandelstam and I. Tamm, *The uncertainty relation between energy and time in nonrelativistic quantum mechanics*, J. Phys. (USSR) 9 (1945), 249–254.
- G. Szegő, *Orthogonal Polynomials*, AMS Colloquium Publications 23 (1939), Ch. XII (Asymptotic behavior of Toeplitz and Chebyshev sums).
- Physlib community formalizations (`leanprover-community/physlib`, `Physlib.CondensedMatter.TightBindingChain`, merged PRs by `naype888-cloud` including velocity band and Mandelstam–Tamm current bounds): `https://github.com/leanprover-community/physlib/pulls?q=is%3Apr+is%3Amerged+author%3Anaype888-cloud`.
