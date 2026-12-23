<!--tauceti-status:v1 {"roadmap":"WidthsOfFunctionClasses","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Tikhomirov's theorem (needs Borsuk–Ulam), bₙ ≤ dₙ, dₙ = bₙ in dimension n + 1, Carl's inequality","state":"untouched"},{"id":"Layer 2","remaining":"matrixCLM, transpose duality, Kolmogorov numbers of diagonal maps, Pinkus's ℓ₁→ℓ∞ bound, Kashin–Garnaev–Gluskin order","state":"untouched"},{"id":"Layer 3","remaining":"3.2 two-sided bounds of order n^(-s/d), 3.3 sharp constant ω_d^(s/d), 3.4 order of the entropy numbers","state":"partial"},{"id":"Layer 4","remaining":"hyperbolicCross and its divisor-sum count, mixedMultiplier and the Kühn–Sickel–Ullrich asymptotic constant","state":"untouched"}],"readme_sha":"18dd3a44e7181de55deabc991ae2a9de930862d011202c67ac13507c6be093cc","roadmap":"WidthsOfFunctionClasses","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: WidthsOfFunctionClasses

This file documents the status of the WidthsOfFunctionClasses roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 has begun. The Fourier-multiplier model of the torus Sobolev embedding, the rearrangement that reduces its approximation numbers to counting lattice points, and the exact values on the circle are proved. The higher-dimensional bounds, the sharp constant and the entropy numbers are still open. Layers 1, 2 and 4 have not begun.

### Named results

- **Exact approximation numbers on the circle** — for the embedding `Hˢ(𝕋) → L²(𝕋)`, the `n`-th approximation number is `(1 + ⌈n/2⌉²)^(-s/2)`, the value `1 + j²` occupying two consecutive indices ([`singularValue_sobolevMultiplier_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Torus/ApproximationNumber.html#TauCeti.UnitAddTorus.singularValue_sobolevMultiplier_one)).
- **Multipliers are diagonal operators** — a Fourier multiplier on `L²(𝕋ᵈ)` has the same approximation numbers as the diagonal operator with the same symbol on `ℓ²(ℤᵈ)` ([`singularValue_fourierMultiplier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Torus/ApproximationNumber.html#TauCeti.UnitAddTorus.singularValue_fourierMultiplier)). The general Hilbert-basis form is [`HilbertBasis.singularValue_diagonal`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Diagonal.html#HilbertBasis.singularValue_diagonal).
- **The counting form of the rearrangement** — for a diagonal operator on any index set, `aₙ ≤ t` holds if and only if at most `n` coefficients have norm above `t` ([`lp.singularValue_diagonalCLM_le_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Diagonal.html#lp.singularValue_diagonalCLM_le_iff)). When an enumeration of the indices orders the coefficient magnitudes decreasingly, the approximation numbers are those magnitudes in that order ([`lp.singularValue_diagonalCLM_of_equiv`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Diagonal.html#lp.singularValue_diagonalCLM_of_equiv)). Every remaining headline of Layers 3 and 4 is meant to go through this step.

### Notable definitions and infrastructure

- **The isotropic Sobolev embedding as a multiplier** — [`sobolevMultiplier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Torus/Sobolev.html#TauCeti.UnitAddTorus.sobolevMultiplier) is the multiplier with symbol [`sobolevWeight`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Torus/Sobolev.html#TauCeti.UnitAddTorus.sobolevWeight) `(1 + |k|²)^(-s/2)`, defined in every dimension `d`. It is proved to be bounded by `1` and monotone in `|k|²`, which is what the lattice-point counts of 3.2 and 3.3 will need.
- **Bounded symbols** — [`boundedSymbol`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Torus/Multiplier.html#TauCeti.UnitAddTorus.boundedSymbol) packages a real symbol bounded by `1` as an element of `ℓ^∞`. It feeds Tau Ceti's existing [`fourierMultiplier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Torus/Multiplier.html#TauCeti.UnitAddTorus.fourierMultiplier), which plays the role of the README's `torusMultiplier`. The mixed-smoothness multiplier of Layer 4 can be built the same way.

### Roadmap coverage

Layer 3 is partial: 3.0 (the multiplier, the symbols and the rearrangement) and 3.1 (the circle) are done, while 3.2 (two-sided bounds of order `n^(-s/d)`), 3.3 (the sharp constant `ω_d^(s/d)`) and 3.4 (entropy numbers) have nothing in the tree. Layers 1, 2 and 4 are untouched. A search of the tree turned up nothing for Tikhomirov's theorem for an inclusion, `bₙ ≤ dₙ`, Carl's inequality, `matrixCLM` and its transpose duality, the diagonal-map Kolmogorov numbers, Pinkus's bound, `hyperbolicCross` or `mixedMultiplier`. Tau Ceti does have the identity case of Kolmogorov numbers equal to one below the dimension, but not the subspace-inclusion form that Layer 1 asks for.

## The frontier

- **Two-sided bounds in dimension `d` (3.2)** — prove `aₙ ≤ 3ˢ n^(-s/d)` and `aₙ ≥ (1 + d)^(-s/2) (n + 1)^(-s/d)` by counting lattice points in cubes. The counting form above is the only input from this roadmap, so this is the nearest target.
- **The sharp constant (3.3)** — prove `n^(s/d) aₙ → ω_d^(s/d)` by inverting the lattice-point asymptotics for Euclidean balls, which the README takes from Mathlib's `ZLattice` counting theorem.
- **Carl's inequality and the entropy numbers (1.4, 3.4)** — Carl's inequality is not in the tree. The upper half of 3.4 waits on it, together with 3.2.
- **Tikhomirov's theorem and `bₙ ≤ dₙ` (1.1–1.3)** — the route goes through the Borsuk–Ulam theorem (TopologicalCombinatorics §4.1). A search of the tree found no Borsuk–Ulam statement, so this layer is blocked on it.
- **Hyperbolic crosses (4.0–4.2)** — define `hyperbolicCross`, `mixedWeight` and `mixedMultiplier`, and prove the divisor-sum decomposition of `#Γ_d(N)`. Summatory bounds for the iterated divisor functions are already in the tree ([`sum_Ioc_zeta_pow_le_mul_harmonic_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/DivisorBounds.html#ArithmeticFunction.sum_Ioc_zeta_pow_le_mul_harmonic_pow)). Whether they match the form 4.1 needs has not been checked.
