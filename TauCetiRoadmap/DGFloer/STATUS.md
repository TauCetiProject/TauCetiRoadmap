<!--tauceti-status:v1 {"roadmap":"DGFloer","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the inductive fundamental chain rel boundary for compact manifolds with corners","state":"partial"},{"id":"Layer 1","remaining":"Palais's local triviality of evaluation Diff(M) → M (item 6); unclear whether Serre E² columns 0 and 1 above row 0 are covered","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"chain systems beyond index difference two, DG Umkehr maps, the fibration theorem for a general base, DG Morse homology of the free loop space","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"Floer moduli spaces: compactness, transversality and gluing, orientations, the geometric Floer complex, symplectic homology","state":"partial"},{"id":"Layer 8","remaining":"chain systems on Floer moduli, the cocycle, the DG Floer complex, continuation, SH with DG coefficients","state":"partial"},{"id":"Layer 9","remaining":"the canonical grading and shift comparison, classical Viterbo with local coefficients, Theorem K","state":"partial"},{"id":"Layer 10","remaining":"Theorems L and M, the cotangent criterion, Theorems A and C; Corollaries D and E exist only as reductions to almost existence","state":"partial"},{"id":"Layer 11","state":"done"}],"readme_sha":"9e828593b7fd76a63c895ac93dadd11c8e3652e9c8cc8d4b7a72e3e0ad3ebcbb","roadmap":"DGFloer","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: DGFloer

This file documents the status of the DGFloer roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2, 3, 4, 6 and 11 are done. Layer 11's summit, the torus criterion, is proved. The Morse layers 0, 1 and 5 are partial. Representing chain systems exist only up to index difference two, so the Morse fibration theorem holds unconditionally only on spheres. Layers 7–10 are also partial. There are no Floer moduli spaces yet, so there is no DG Floer complex and none of Theorems A, C, K, L or M.

### Named results

- **The torus criterion** — a compact connected Lie group is [aspherical exactly when it is a torus](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/TorusCriterion.html#TauCeti.Lie.isAspherical_iff_exists_continuousMulEquiv_torus)., since a non-abelian one [receives an essential `SU(2)`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/TorusCriterion.html#TauCeti.Lie.exists_not_nullhomotopic_of_not_isLieAbelian).
- **Brown's fibration theorem** — for a Hurewicz fibration over a path-connected base, [the twisted complex of a Brown model with fibre-chain coefficients computes the homology of the total space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/BaseChange.html#TauCeti.BrownModel.quasiIso_fibrationComparisonCochainMap_of_isHurewiczFibration).
- **The Morse fibration theorem on spheres** (BDHO Theorem 7.2.1 for `B = Sⁿ`, `n ≥ 2`) — DG Morse homology of the height function with fibre-chain coefficients computes the homology of the total space, [with no hypothesis on chains](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Sphere/FundamentalClass.html#TauCeti.IsAdaptedPseudoGradient.exists_twistingChainSystem_forall_exists_coefficientDifferential_eq_sphereHeight).
- **Proposition 5.11** (Barraud–Damian–Humilière–Oancea) — if the homotopy groups of `Q` detect `d`, then [the kernel of the constant-loop direct map `i_{Q*}` is not killed by `d`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/ConstantLoop.html#TauCeti.BrownModel.exists_smul_ne_zero_homologyMap_directMap_constContractibleLoop).
- **The triviality criterion for the Viterbo twist** — on an orientable manifold the twist is [trivial exactly when `w₂(TM)` vanishes on the torus classes](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/ViterboTwist/Tangent.html#TauCeti.HomologicalOrientation.tangentViterboTwist_eq_one_iff).

### Notable definitions and infrastructure

- **Brown models** are semi-free models of the based path chains. [Every space has one](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/Map.html#TauCeti.nonempty_brownModel). Semi-free resolutions, including those of pairs, are [unique up to homotopy equivalence](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Twisted/RowFinite/Lifting.html#TauCeti.exists_rowFiniteHomologous_homotopy_rel).
- **Representing chain systems and continuation maps** make the DG Morse complex an invariant. Over `ℤ` with orientations, chain systems exist [in index difference at most two](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Broken/Representing.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.exists_isRepresenting_of_morseOrientation). [Continuation maps](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Continuation.html#TauCeti.IsAdaptedPseudoGradient.dgMorseComplexContinuationHom) do not depend on their chain systems up to homotopy. Starting from a minimum, the continuation cocycle's entries [have augmentations that sum to a unit](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Continuation/Augmentation.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmaleMap.isUnit_sum_loopChainAugmentation_morseContinuationCocycle_ν).
- **Torus classes and the Chern transgression.** A loop of free loops has a torus class in `H₂`. For a complex vector bundle, the first Chern number on the swept torus [factors through that class](https://taucetiproject.org/docs/TauCeti/Topology/VectorBundle/Complex/ChernCocycle.html#TauCeti.exists_addMonoidHom_freeLoopTorusClassHom_eq_freeLoopClutchingNumberHom).

### Roadmap coverage

- **Done: Layers 2, 3, 4, 6 and 11.** Layer 11 includes its `SO(3)` check: the finite cover is [the double cover `SU(2) → SO(3)`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/Unitary/DoubleCover/FiniteCover.html#TauCeti.SU2.torusProdDerivedCoverContinuousMulEquiv).
- **Layer 0 is partial.** It lacks the inductive fundamental chain rel boundary for manifolds with corners.
- **Layer 1 is partial.** It lacks Palais's local triviality of evaluation `Diff(M) → M`. It is unclear whether the Serre `E²` columns `0` and `1` above the bottom row are covered.
- **Layer 5 is partial.** It has:
  - DG Morse complexes and continuation maps;
  - the fibration theorem on spheres;
  - [a Morse fibration comparison over aspherical bases](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Aspherical.html#TauCeti.IsAdaptedPseudoGradient.exists_coefficientDifferential_eq_and_morseFibrationComparison_add_eq_of_groupAlgebra), which still carries hypotheses on the cocycle at its lowest critical point.

  It lacks chain systems beyond index difference two, DG Umkehr maps, the fibration theorem over a general base, and DG Morse homology of `𝓛Q`.
- **Layers 7–10 are partial.**
  - Layer 7 has energy, action, the Conley–Zehnder index, no-escape, and Floer and PSS complexes built from given counts, but no moduli spaces.
  - Layer 8 has the direct-limit algebra.
  - Layer 9 has only the Viterbo twist.
  - Layer 10 has Lemma 3.41 and Propositions 5.11 and 5.13. It reduces [Corollary D](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Cotangent/Bundle/Magnetic.html#TauCeti.CotangentBundle.exists_hasContractibleAlmostExistence_magneticSymplecticForm_of_symplecticForm) and Corollary E to almost existence, but lacks Theorems L, M, A and C and the cotangent criterion.

## The frontier

- **The fibration theorem over aspherical bases:** the comparison still needs its cocycle and cycle hypotheses discharged, or shown to hold for a chosen Morse function. The new unit-augmentation results from a minimum are of that kind but do not yet do it.
- **Representing chain systems in every index difference** (Layer 5 item 1): the corner structure of twice-broken trajectories is in place. General existence still needs Layer 0's fundamental chains for manifolds with corners. The fibration theorem over a general base needs these chain systems in turn.
- **DG Umkehr maps** (Layer 5 item 3): Layer 10 needs `f_!` with DG coefficients and the identity `f_* f_! = d · Id`. Only the singular-homology shriek maps exist.
- **Palais's evaluation bundle** (Layer 1 item 6): the local sections and the principal-bundle structure of evaluation over the orbit remain.
- **Floer moduli spaces** (Layer 7 item 2): the Floer and PSS complexes await counts, which need compactness, transversality and gluing; symplectic homology depends on them too.
