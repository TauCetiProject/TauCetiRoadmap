<!--tauceti-status:v1 {"roadmap":"WidthsOfFunctionClasses","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.1 Kolmogorov numbers of diagonal maps (Gelfand side done), 2.5 Pinkus's ℓ₁→ℓ∞ bound, 2.6 Kashin–Garnaev–Gluskin order","state":"partial"},{"id":"Layer 3","remaining":"3.3 sharp constant ω_d^(s/d)","state":"partial"},{"id":"Layer 4","remaining":"mixedWeight, mixedMultiplier and the Kühn–Sickel–Ullrich limit 4.2","state":"partial"}],"readme_sha":"18dd3a44e7181de55deabc991ae2a9de930862d011202c67ac13507c6be093cc","roadmap":"WidthsOfFunctionClasses","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: WidthsOfFunctionClasses

This file documents the status of the WidthsOfFunctionClasses roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the comparison of widths, is done, including Tikhomirov's theorem and Carl's inequality. Layers 2, 3 and 4 are each done apart from a few named targets: in Layer 2 the Kolmogorov side of 2.1, Pinkus's `ℓ₁ → ℓ∞` bound and the Kashin–Garnaev–Gluskin order; in Layer 3 the sharp constant; in Layer 4 all of mixed smoothness.

### Named results

- **Tikhomirov's theorem** — the inclusion of an `(n+1)`-dimensional subspace into its ambient space has Kolmogorov numbers `1` up to index `n`. Two results follow from it: Bernstein numbers lie below Kolmogorov numbers ([`bernsteinNumber_le_kolmogorovNumber`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Tikhomirov.html#ContinuousLinearMap.bernsteinNumber_le_kolmogorovNumber)), and the two agree on an `(n+1)`-dimensional source ([`kolmogorovNumber_eq_bernsteinNumber_of_finrank`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Tikhomirov.html#ContinuousLinearMap.kolmogorovNumber_eq_bernsteinNumber_of_finrank)) ([`kolmogorovNumber_subtypeL_eq_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Tikhomirov.html#Submodule.kolmogorovNumber_subtypeL_eq_one)).
- **Carl's inequality** — a bound `m^r d_{m−1}(T) ≤ B` for `m ≤ n` gives `k^r e_k(T) ≤ C B` for `k ≤ n`. It holds for operators between seminormed spaces over `ℝ` or `ℂ`, and a big-O corollary follows. On the torus it gives the order `n^(-s/d)` of the entropy numbers of `Hˢ(𝕋ᵈ) → L²(𝕋ᵈ)` ([`entropyNumber_le_of_kolmogorovNumber_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Entropy/Carl.html#ContinuousLinearMap.entropyNumber_le_of_kolmogorovNumber_le), [`entropyNumber_sobolevMultiplier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Torus/EntropyNumber.html#TauCeti.UnitAddTorus.entropyNumber_sobolevMultiplier)).
- **Pinkus's widths of diagonal maps from `ℓ₁` to `ℓ₂`** — for decreasing positive coefficients, `dₙ = aₙ = max_{n<r≤M} ((r − n)/∑_{k<r} σ_k^(-2))^(1/2)`. For the identity this is `((M − n)/M)^(1/2)`. The proof goes through Horn's lemma on the diagonals of projections ([`kolmogorovNumber_matrixCLM_diagonal_one_two_of_antitone`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Diagonal/OneTwo.html#TauCeti.kolmogorovNumber_matrixCLM_diagonal_one_two_of_antitone)).
- **Transpose duality** — for conjugate exponent pairs, the Kolmogorov numbers of a matrix from `ℓ_p` to `ℓ_q` are the Gelfand numbers of its transpose from `ℓ_{q'}` to `ℓ_{p'}` ([`kolmogorovNumber_matrixCLM_eq_gelfandNumber_transpose`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/Duality.html#TauCeti.kolmogorovNumber_matrixCLM_eq_gelfandNumber_transpose)).
- **The size of the hyperbolic cross** — `#Γ_d(N) / (N (log N)^(d−1)) → 2ᵈ / (d − 1)!`, sharpening the bound `#Γ_d(N) ≤ 3ᵈ N (1 + log N)^(d−1)` ([`tendsto_card_hyperbolicCross`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperbolicCross/Asymptotic.html#TauCeti.tendsto_card_hyperbolicCross), [`card_hyperbolicCross_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HyperbolicCross.html#TauCeti.card_hyperbolicCross_le)).

### Notable definitions and infrastructure

- **The Sobolev embedding as a Fourier multiplier** — [`sobolevMultiplier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Torus/Sobolev.html#TauCeti.UnitAddTorus.sobolevMultiplier). A multiplier has the approximation numbers of its diagonal model ([`singularValue_fourierMultiplier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Torus/ApproximationNumber.html#TauCeti.UnitAddTorus.singularValue_fourierMultiplier)), so every width on the torus becomes a lattice-point count. This is how the circle formula and the two-sided bounds `aₙ ≍ n^(-s/d)` were proved.
- **Matrices between finite sequence spaces** — [`matrixCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Lp/PiLp/Matrix/CLM.html#TauCeti.matrixCLM), the setting of every Layer 2 theorem, including the `ℓ₁` lifting identity `aₙ = dₙ`.
- **Finite-dimensional Hölder duality** — [`PiLp.dualEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Lp/PiLp/Holder.html#PiLp.dualEquiv) identifies `ℓ_p` isometrically with the dual of `ℓ_q` at conjugate exponents, including `1` and `∞`. Under it the dual of a matrix is its transpose, which is what turns abstract duality into 2.4.

### Roadmap coverage

Layer 1 (1.1–1.4) is done. Layer 2 is partial:
- 2.0, 2.2, 2.3 and 2.4 are done.
- In 2.1, the Gelfand side is in the tree. Gelfand numbers of diagonal maps into a smaller exponent equal their approximation numbers ([`gelfandNumber_matrixCLM_diagonal`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/PiLpDiagonal.html#TauCeti.gelfandNumber_matrixCLM_diagonal)), and those are given by Pietsch's tail formula ([`singularValue_matrixCLM_diagonal_fin`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SNumbers/PiLpDiagonal.html#TauCeti.singularValue_matrixCLM_diagonal_fin)). A search found no headline Kolmogorov statement.
- A search found nothing for 2.5 or 2.6.

Layer 3 is done except 3.3, the sharp constant `ω_d^(s/d)`. Layer 4 is partial: the cross and all of 4.1 are done, but searches found no `mixedWeight`, no `mixedMultiplier` and no 4.2.

## The frontier

- **Kolmogorov numbers of diagonal maps (2.1)** — `dₙ(diagOp p q σ)` should follow from transpose duality, since a diagonal matrix is its own transpose, applied to the Gelfand and Pietsch results already in the tree. The approximation numbers from `ℓ∞` (`singularValue_diagOp_top`) also need checking. It is unclear from the summaries whether Pietsch's formula already covers source exponent `∞`.
- **Pinkus's lower bound from `ℓ₁` to `ℓ∞` (2.5)** — both ingredients are now present: the identity case of 2.2 and transpose duality. What remains is the Cauchy–Schwarz argument on the min-max.
- **Mixed smoothness (4.0, 4.2)** — define `mixedWeight` and `mixedMultiplier`, then prove the Kühn–Sickel–Ullrich limit `(2ᵈ/(d−1)!)ˢ`. The counting input from 4.1 is now complete.
- **The sharp constant (3.3)** — prove `n^(s/d) aₙ → ω_d^(s/d)` by inverting lattice-point asymptotics for Euclidean balls, along the README's route through Mathlib's `ZLattice` counting theorem.
- **Kashin–Garnaev–Gluskin (2.6)** — the CompressedSensingRecovery inputs are in the tree: the identification of the [Gelfand width of the `ℓ₁` ball](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/GelfandWidth/L1Ball/Basic.html#PiLp.gelfandWidth_l1Ball_eq_gelfandNumber) with a Gelfand number, and its [lower](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/GelfandWidth/L1Ball/LowerBound.html#PiLp.le_gelfandWidth_l1Ball) and [upper](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/GelfandWidth/L1Ball/UpperBound.html#PiLp.gelfandWidth_l1Ball_le) bounds. What remains is to dualize them through 2.4 and match the exponent ranges.
