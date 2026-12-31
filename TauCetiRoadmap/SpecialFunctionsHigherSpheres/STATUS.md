<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsHigherSpheres","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"double-coset statement and the Gel'fand pair (SO(n), K_η); Haar-to-sphere and uniqueness for SO(n) itself, not only the full rotation group","state":"partial"},{"id":"Layer 2","remaining":"irreducible subrepresentations of L²(S^{n-1}) (2.2) and the H_l as exactly the class-one representations (2.3)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"n = 2 cases of 4.1/4.3; zonal spherical functions and classification (4.4); Gegenbauer addition theorem (4.5); plane waves and Bochner (4.6)","state":"partial"},{"id":"Layer 5","remaining":"branching norm, orthogonality and isotypic components (5.1); Gel'fand–Tsetlin basis and associated spherical functions (5.2)","state":"partial"},{"id":"Layer 6","remaining":"disc density and Gel'fand pair (6.1); H^{p,q} decomposition; disk bound and completeness; class one (6.4); 6.5–6.6","state":"partial"}],"readme_sha":"a7b4fde89dc4f545a5f2b2fb85e116bd6f5d90eff1252a2217f7124307e275d6","roadmap":"SpecialFunctionsHigherSpheres","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: SpecialFunctionsHigherSpheres

This file documents the status of the SpecialFunctionsHigherSpheres roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 is done, and the integral core of Layer 4 is in place for `n ≥ 3`: the addition theorem, the reproducing kernel, Funk–Hecke, orthogonality and the product formula. Partial are the group-theoretic statements of Layers 1–2 (double cosets, Gel'fand pair, the class-one classification), the branching norm and Gel'fand–Tsetlin basis, and most of the complex sphere. Nothing has begun on the zonal spherical functions, the Gegenbauer addition theorem, plane waves, or §§6.5–6.6.

### Named results

- **The Funk–Hecke formula** — for `n ≥ 3`, `p ∈ H_l` and `f` integrable against `(1 - t²)^{(n-3)/2}`, `∫ p(x) f(⟪η, x⟫) dσ(x) = λ_l(f) p(η)` ([`integral_sphereEval_smul_comp_inner`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/FunkHecke.html#TauCeti.integral_sphereEval_smul_comp_inner)).
- **The addition theorem** — for `n ≥ 3` and an `L²(σ)`-orthonormal basis of `H_l`, `∑ᵢ Yᵢ(x) Yᵢ(y) = dim H_l · ω_{n,l}(⟪x, y⟫)`. This function is also the kernel of the orthogonal projection onto degree `l` ([`sum_sphereEval_mul_sphereEval_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Addition.html#TauCeti.sum_sphereEval_mul_sphereEval_eq)).
- **Uniqueness of the zonal harmonic** — for `n ≥ 3`, every harmonic of degree `l` invariant under the rotations fixing `η` is `p(η) Z_{l,η}`. Funk–Hecke and the addition theorem rest on it ([`eq_smul_zonalHarmonic`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Uniqueness.html#TauCeti.eq_smul_zonalHarmonic)).
- **The Gegenbauer generating function** — `∑_l C_l^{(λ)}(t) zˡ = (1 - 2tz + z²)^{-λ}` for every real `λ`, `|t| ≤ 1` and `|z| < 1` ([`hasSum_gegenbauer`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Gegenbauer/GeneratingFunction.html#Polynomial.hasSum_gegenbauer)).
- **Branching `O(m + 1) ↓ O(m)`** — for `m ≥ 1`, `H_l(ℝ^{m+1})` restricted to the orthogonal group of the first `m` coordinates is the direct sum of the `H_k(ℝᵐ)`, `k ≤ l`, as representations ([`branchHarmonicEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Branching/Equivariance.html#TauCeti.branchHarmonicEquiv)).

### Notable definitions and infrastructure

- **The zonal polynomial** [`zonalPolynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Zonal/Polynomial.html#TauCeti.zonalPolynomial) `ω_{n,l}`. With its Gegenbauer, Jacobi and Laplace forms, its differential equation and the bound `|ω_{n,l}| ≤ 1`, every Layer 4 identity is stated in normalized form.
- **The polar-angle density** [`integral_comp_inner_uniformSphereMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Sphere/PolarAngle.html#TauCeti.Probability.integral_comp_inner_uniformSphereMeasure), with the constant [`polarConstant`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Sphere/PolarAngle.html#TauCeti.Probability.polarConstant) `c_n`, turns sphere integrals of zonal functions into one-variable integrals. It is the input still missing for the branching norm.
- **The `L²` pairing on `H_l`** [`sphereForm`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/Sphere/L2Pairing.html#TauCeti.sphereForm). It is positive definite and orthogonally invariant, the unitary structure that matrix coefficients `⟪Z, g · Z⟫` need.

### Roadmap coverage

- **Layer 3** is done.
- **Layer 1** is partial. Done: transitivity, transitivity of the stabilizer on parallel spheres, the polar-angle density with `c_n`, and invariance. [Haar to sphere](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Sphere/Rotation.html#TauCeti.Probability.map_smul_haarProb) and [uniqueness of the invariant law](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Uniform/Sphere/Rotation.html#TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure) are also proved, but for the rotation group `unitary (E →L[ℝ] E)` rather than `SO(n)`. Missing: the double-coset statement and the Gel'fand pair.
- **Layer 2** is partial. The dimension, the inequivalence and the uniqueness bullet of §2.3 are done, and so are the `L²` density of spherical harmonics and their orthogonality across degrees. Missing: the classification of irreducible subrepresentations, and the `H_l` as exactly the class-one representations.
- **Layer 4** is partial. Done for `n ≥ 3`: §§4.1–4.3, including the integrable form of Funk–Hecke, and the §4.4 product formula. Not done: the `n = 2` cases, the zonal spherical functions and their classification, §4.5 and §4.6.
- **Layer 5** is partial. Done: §5.1's harmonicity, decomposition and dimension, now also as an isomorphism of representations. Missing: the branching norm, the orthogonality and isotypic statements, and §5.2.
- **Layer 6** is partial. Done: transitivity, the dimension counts of §6.2, the disk polynomials with their orthogonality, and the `U(n)`-zonal harmonic. Missing: the disc density, the Gel'fand pair, the decomposition and irreducibility of `H^{p,q}`, the disk bound and completeness, class one in §6.4, and §§6.5–6.6.

## The frontier

- **The branching norm (§5.1)**: compute `‖branchHarmonic m l k h‖² = κ ‖h‖²` and the orthogonality of the images. The polar-angle density with `c_n` and the invariant pairing on `H_l` are now available.
- **Zonal spherical functions (§4.4)**: define `ω_{n,l}(⟪η, g η⟫)`, prove its functional equation, and identify it with `⟪Z, g · Z⟫/⟪Z, Z⟫`. The product formula and the invariant pairing are in place.
- **Double cosets and the Gel'fand pair (§§1.1, 1.3)**: the stabilizer is already transitive on parallel spheres, and [Gel'fand's criterion](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/Convolution/GelfandPair.html#MeasureTheory.Measure.isGelfandPair_of_antiAut) is in the tree. What remains is the double-coset statement and applying the criterion with `σ(g) = g⁻¹`.
- **Class one for `U(n)` (§6.4)**: show that a stabilizer-invariant element of `H^{p,q}` is `f(η) · diskHarmonic`. This needs the unitary stabilizer's transitivity on the sets `{⟪η, ξ⟫ = w, |ξ| = r}` and uniqueness for the disk-polynomial coefficient recurrence.
- **The circle case of Layer 4**: the addition theorem, the reproducing property and Funk–Hecke are stated for `n ≥ 3`, while the roadmap asks for `n ≥ 2`.
