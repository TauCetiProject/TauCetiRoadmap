<!--tauceti-status:v1 {"roadmap":"DGFloer","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the inductive fundamental chain rel boundary for compact manifolds with corners","state":"partial"},{"id":"Layer 1","remaining":"Serre E2 columns 0 and 1 for rows q \u003e 0 (unclear if covered), shriek maps as Pontryagin-Thom collapses, the fundamental-class formula","state":"partial"},{"id":"Layer 2","remaining":"loop maps of Hurewicz fibrations on positive-duration Moore loops","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the basepoint-change comparison of Brown's cocycle","state":"partial"},{"id":"Layer 5","remaining":"chain systems beyond index difference two, DG Umkehr maps, the fibration theorem for a general base, DG Morse homology of the free loop space","state":"partial"},{"id":"Layer 6","remaining":"the completion of an abstract Liouville domain and Corollary E's graph construction","state":"partial"},{"id":"Layer 7","remaining":"compactness, transversality and gluing, orientations, the Floer complex, symplectic homology","state":"partial"},{"id":"Layer 8","remaining":"chain systems on Floer moduli, the cocycle, the DG Floer complex, continuation, SH with DG coefficients","state":"partial"},{"id":"Layer 9","remaining":"the canonical grading and shift comparison, classical Viterbo with local coefficients, Theorem K","state":"partial"},{"id":"Layer 10","remaining":"Theorems L and M, the cotangent criterion, Theorems A and C, Corollaries D and E","state":"partial"},{"id":"Layer 11","remaining":"the finite cover T x K to G, finiteness of Z(K), and the torus criterion","state":"partial"}],"readme_sha":"de1223262deeac32c5823a4710c588791332570d3cd6cd0ca3ed628f050b2040","roadmap":"DGFloer","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: DGFloer

This file documents the status of the DGFloer roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 is complete and every other layer is partial. Layer 10 has Propositions 5.11 and 5.13 but none of the criteria, Layer 5 has its fibration theorem only on spheres and the circle, and Layer 7 has no Floer complex.

### Named results

- **Proposition 5.11** (Barraud–Damian–Humilière–Oancea, BDHO) — if the homotopy groups of `Q` detect `d`, then [the kernel of the constant-loop direct map `i_{Q*}` with coefficients `C_*(Ω𝓛₀Q)` is not killed by `d`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/ConstantLoop.html#TauCeti.BrownModel.exists_smul_ne_zero_homologyMap_directMap_constContractibleLoop).
- **Proposition 5.13** (BDHO) — if `π ∘ φ` has degree `d`, then [the kernel of the shriek map `π_!` is `d`-torsion](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Shriek/Lefschetz.html#TauCeti.HomologicalOrientation.zsmul_eq_zero_of_shriekIntoRel_eq_zero).
- **Brown's fibration theorem** — for a Hurewicz fibration over a path-connected base, [the twisted complex of a Brown model with fibre-chain coefficients computes the homology of the total space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/BaseChange.html#TauCeti.BrownModel.quasiIso_fibrationComparisonCochainMap_of_isHurewiczFibration). Over a base that is not path connected, [the sum over its path components does](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/Disconnected.html#TauCeti.BrownModel.quasiIso_projFibrationComparisonFamilyCochainMap).
- **The Morse fibration theorem on spheres** (BDHO Theorem 7.2.1 for `B = Sⁿ`, `n ≥ 2`) — for the height function, [DG Morse homology with fibre-chain coefficients computes the homology of the total space](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Sphere/Fibration.html#TauCeti.IsAdaptedPseudoGradient.exists_coefficientDifferential_eq_and_morseFibrationComparison_add_eq_sphereHeight), and its index spectral sequence is the Serre spectral sequence.
- **The triviality criterion for the Viterbo twist** — on an orientable manifold the twist `η₀` is [trivial exactly when `w₂(TM)` vanishes on the torus classes](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/ViterboTwist/Tangent.html#TauCeti.HomologicalOrientation.tangentViterboTwist_eq_one_iff), so it is trivial on spin manifolds and on the circle.

### Notable definitions and infrastructure

- **Brown models** are semi-free twisting cocycles quasi-isomorphic to the based path chains. [Every space has one](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/Map.html#TauCeti.nonempty_brownModel), and on a CW complex one can now be [built cell by cell](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/SemifreeModel.html#TauCeti.exists_semifreeModel_pathFromChain), as Layer 4 asks.
- **Representing chain systems** make the DG Morse complex an invariant. In index difference at most two they exist over `𝔽₂`-like rings, and now also [over `ℤ` given orientations](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Broken/Representing.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.exists_isRepresenting_of_morseOrientation). With them come [continuation maps between DG Morse complexes](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Continuation.html#TauCeti.IsAdaptedPseudoGradient.dgMorseComplexContinuationHom).
- **The colimit spectral sequence of a continuation system** [converges to the direct limit under condition (B)](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Twisted/SpectralSequence/ColimitConvergence.html#TauCeti.ContinuationSystem.isColimitIndexPageXAbutmentGradedCocone). This is the algebraic content of BDHO Theorem 3.49(ii); no DG Floer complex feeds it yet.

### Roadmap coverage

Layer 3 is done; the rest are partial:

- **Layers 0–2 and 4**: Layer 0 lacks the inductive fundamental chain for manifolds with corners. Layer 1 lacks the Pontryagin–Thom form of shriek maps and the fundamental-class formula; whether Serre `E²` columns `0` and `1` above the bottom row are covered is unclear. Layer 2 lacks loop maps on positive-duration Moore loops. Layer 4 now has the cell-by-cell Brown model, but lacks the basepoint-change comparison.
- **Layer 5** has DG Morse complexes with continuation maps, both second-page identifications and the fibration theorem on spheres. It lacks chain systems beyond index difference two, DG Umkehr maps, the fibration theorem over a general base, and DG Morse homology of `𝓛Q`.
- **Layers 6–8**: Layer 6 lacks completions of abstract Liouville domains and Corollary E's graph construction. Layer 7 has energy, action, index and grading pieces, no-escape and an integrated maximum principle, but no moduli spaces or Floer complex. Layer 8 has item 7's direct-limit algebra and the action-parametrized Moore paths of Floer cylinders.
- **Layers 9–11**: Layer 9 has the Viterbo twist computed from `w₂`. The canonical grading, classical Viterbo with local coefficients and Theorem K remain. Layer 10 has Lemma 3.41, Propositions 5.11 and 5.13, and checks of Theorem C's hypotheses for `ℝPᴺ`. Theorems L and M, the cotangent criterion, Theorems A and C, and Corollaries D and E remain. Layer 11 lacks the finite cover `T × K → G`.

## The frontier

- **Representing chain systems in every index difference** (Layer 5 item 1): these are done through index difference two, over `ℤ` as well as `𝔽₂`. The higher cases need Layer 0's fundamental chains for manifolds with corners.
- **The Morse fibration theorem for a general closed base** (Layer 5 item 4): it waits on the item above.
- **DG Umkehr maps** (Layer 5 item 3): Layer 10 needs `f_!` with DG coefficients and `f_* f_! = d · Id`. None exists yet.
- **The canonical grading** (Layer 9 item 1): the twist's `w₂` part is done; the grading of Floer homology of `T*Q` and the shift comparison for `η_gr` remain.
- **Symplectic homology** (Layer 7 item 5, then Layer 8 item 7): slope Hamiltonians, no-escape, the maximum principle and the direct-limit algebra are ready; the Floer complex, which needs compactness, transversality and gluing, is not.
