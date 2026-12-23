<!--tauceti-status:v1 {"roadmap":"QuantumGroupModularData","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"quantum-trace comparison with the Weyl alternating sum, nonzero denominators, then transport of S² and Verlinde","state":"untouched"},{"id":"Layer 2","remaining":"translation lattices, corrected Table 1 symmetries and transparent simples with signs, semisimple products","state":"untouched"},{"id":"Layer 3","remaining":"X-labelled subcategory traces, transparency criterion, ordinary modularization with fixed-point resolution","state":"untouched"},{"id":"Layer 4","remaining":"A1 Verlinde/fusion rule, unnormalized d and S, A1 category comparison; §4.1 fields and congruence, §4.2 integral models","state":"partial"}],"readme_sha":"d8c5c5ae2820745bc3cd674e0eb1e28c834455c9094a326914e00cb9da8d6c3d","roadmap":"QuantumGroupModularData","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: QuantumGroupModularData

This file documents the status of the QuantumGroupModularData roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the finite type-A1 sine-matrix and twist computations of §4.3 have landed. They cover two of the three finite statements in `Suggested.lean`. The A1 Verlinde/fusion identity, the comparison with the actual rank-one category, and all of Layers 1–3 have not begun, and neither have §§4.1–4.2.

### Named results

- **Sine-matrix involution for type A1**: at every level k, the normalized matrix √(2/(k+2))·sin((a+1)(b+1)π/(k+2)) on labels 0,…,k squares to the identity ([`normalizedS_square`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/TypeA1.html#TauCeti.QuantumGroupModularData.normalizedS_square)). This is the A1 form of sMat² = C with self-dual labels.
- **Symmetry and positive unit row**: the same matrix is [symmetric](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/TypeA1.html#TauCeti.QuantumGroupModularData.isSymm_normalizedS) and has real entries, and its unit row has [positive](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/TypeA1.html#TauCeti.QuantumGroupModularData.normalizedS_zero_re_pos), hence [nonzero](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/TypeA1.html#TauCeti.QuantumGroupModularData.normalizedS_zero_ne_zero), entries, so dividing by it in a Verlinde sum is legitimate.
- **Finite order of the A1 twist**: every ribbon twist θₐ = exp(πi·a(a+2)/(2(k+2))) and every inverse-twist entry Tₐₐ satisfies x^{4(k+2)} = 1, including k = 0 ([`inverseTwist_order`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/TypeA1.html#TauCeti.QuantumGroupModularData.inverseTwist_order), [`twist_pow_eq_one`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/TypeA1.html#TauCeti.QuantumGroupModularData.twist_pow_eq_one)).

### Notable definitions and infrastructure

- **The A1 modular data as finite matrices**: the [normalized sine matrix](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/TypeA1.html#TauCeti.QuantumGroupModularData.normalizedS), the [ribbon twist](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/TypeA1.html#TauCeti.QuantumGroupModularData.twist) and the [inverse twist](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/TypeA1.html#TauCeti.QuantumGroupModularData.inverseTwist) follow the README's positive-phase, T = diag(θ⁻¹) convention, ready for the Verlinde target and the category comparison.
- **Link to discrete sine vectors**: the matrix entries are identified with √(2/(k+2)) times the [discrete sine vectors](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/TridiagonalToeplitz.html#TauCeti.sineVector) on k+1 interior points ([`normalizedS_apply_eq_sineVector`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/TypeA1.html#TauCeti.QuantumGroupModularData.normalizedS_apply_eq_sineVector)). This brings their orthogonality theory to bear on the S-matrix.

### Roadmap coverage

Layer 4 is partial. In §4.3, the normalized S-matrix involution, its symmetry, the nonzero unit row and the twist order hold as finite-matrix statements. Still open in §4.3 are the unnormalized dₐ and Sₐᵦ, the finite Verlinde sum and fusion rule, and the match with the rank-one root-of-unity category. The cyclotomic field, normalization and congruence work of §4.1 and the integral models of §4.2 have not begun. Layers 1, 2 and 3 are untouched: searches of the library turn up no quantum-trace/Weyl-sum comparison, no Sawin-type translation-lattice or transparent-simple computation, and no intermediate-lattice or modularization work under this roadmap. The generic Verlinde-coefficient and S-matrix API already in the library is the kind of generic material the README assigns to BraidedFusionAndModularData, not to this roadmap.

## The frontier

- **A1 Verlinde sum**: prove that Σ_z S_az S_bz S_cz / S_0z equals the truncated Clebsch–Gordan coefficient (1 when |a−b| ≤ c ≤ min(a+b, 2k−a−b) and a+b+c is even, 0 otherwise). This is the last of the three `Suggested.lean` targets. The involution and nonzero unit row it needs are in place.
- **Unnormalized A1 data**: define dₐ = sin((a+1)π/(k+2))/sin(π/(k+2)) and the unnormalized Sₐᵦ, and relate them to the normalized matrix through the total dimension.
- **A1 category comparison**: match these labels, twists and fusion multiplicities with the rank-one root-of-unity category of QuantumGroupsAtRootsOfUnity §10.1. Without this the finite identities say nothing about the quantum group.
- **Layer 1 trace comparison and Weyl formula**: identify the quantum trace of the double braiding with the Weyl alternating-sum ratio Bλμ/B₀₀, with nonzero denominators. This depends on the supplier's semisimplified C(G,q,s) category, which `Suggested.lean` notes was not available to state against.
- **Layer 2 full-lattice modularity**: the two affine translation lattices and the corrected Sawin Table 1 of transparent simples. This waits on Layer 1.
