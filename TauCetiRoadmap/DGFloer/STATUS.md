<!--tauceti-status:v1 {"roadmap":"DGFloer","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306","ts":"2026-12-12T13:41:50Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the inductive fundamental chain rel boundary for compact manifolds with corners","state":"partial"},{"id":"Layer 1","remaining":"Palais's local triviality of evaluation Diff(M) → M (item 6); unclear whether Serre E² columns 0 and 1 above row 0 are covered","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"chain systems beyond index difference two, DG Umkehr maps, the fibration theorem for a general base, DG Morse homology of the free loop space","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","remaining":"Floer moduli spaces: compactness, transversality and gluing, orientations, the geometric Floer complex, symplectic homology","state":"partial"},{"id":"Layer 8","remaining":"chain systems on Floer moduli, the cocycle, the DG Floer complex, continuation, SH with DG coefficients","state":"partial"},{"id":"Layer 9","remaining":"the canonical grading and shift comparison, classical Viterbo with local coefficients, Theorem K","state":"partial"},{"id":"Layer 10","remaining":"Theorems L and M, the cotangent criterion, Theorems A and C; Corollaries D and E exist only as reductions to almost existence","state":"partial"},{"id":"Layer 11","state":"done"}],"readme_sha":"b0c641dbfd706d426b5d3861d43f9f0091d892e640d1a28064a1b2fd26c74f7b","roadmap":"DGFloer","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306"}-->
# Status: DGFloer

This file documents the status of the DGFloer roadmap up until `8453fb1` (2026-12-12T13:41:50Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2, 3, 4, 6 and 11 are done, and Layer 11's summit, the torus criterion, is proved. The Morse layers 0, 1 and 5 are partial: there are no representing chain systems beyond index difference two, so the fibration theorem holds only on spheres. Layers 7–10 are partial. No Floer moduli spaces exist yet, so no DG Floer complex and none of Theorems A, C, K, L or M.

### Named results

- **The torus criterion** — a compact connected Lie group is [aspherical exactly when it is a torus](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/TorusCriterion.html#TauCeti.Lie.isAspherical_iff_exists_continuousMulEquiv_torus). The proof shows that a non-abelian one [receives an essential `SU(2)`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/TorusCriterion.html#TauCeti.Lie.exists_not_nullhomotopic_of_not_isLieAbelian).
- **Brown's fibration theorem** — for a Hurewicz fibration over a path-connected base, [the twisted complex of a Brown model with fibre-chain coefficients computes the homology of the total space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/BaseChange.html#TauCeti.BrownModel.quasiIso_fibrationComparisonCochainMap_of_isHurewiczFibration).
- **The Morse fibration theorem on spheres** (BDHO Theorem 7.2.1 for `B = Sⁿ`, `n ≥ 2`) — DG Morse homology of the height function with fibre-chain coefficients computes the total space's homology, [with no hypothesis on chains](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Sphere/FundamentalClass.html#TauCeti.IsAdaptedPseudoGradient.exists_twistingChainSystem_forall_exists_coefficientDifferential_eq_sphereHeight), and its representing chain systems [exist over every ring](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Sphere/FundamentalClass.html#TauCeti.IsAdaptedPseudoGradient.exists_isRepresenting_isFundamentalClassRel_sphereHeight).
- **Proposition 5.11** (Barraud–Damian–Humilière–Oancea, BDHO) — if the homotopy groups of `Q` detect `d`, then [the kernel of the constant-loop direct map `i_{Q*}` is not killed by `d`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/ConstantLoop.html#TauCeti.BrownModel.exists_smul_ne_zero_homologyMap_directMap_constContractibleLoop).
- **The triviality criterion for the Viterbo twist** — on an orientable manifold the twist is [trivial exactly when `w₂(TM)` vanishes on the torus classes](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/ViterboTwist/Tangent.html#TauCeti.HomologicalOrientation.tangentViterboTwist_eq_one_iff).

### Notable definitions and infrastructure

- **Brown models** are semi-free models of the based path chains. [Every space has one](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/Map.html#TauCeti.nonempty_brownModel), and on a CW complex one can be [built cell by cell](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/SemifreeModel.html#TauCeti.exists_semifreeModel_pathFromChain). Basepoint change is [a quasi-isomorphism](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/BasepointChange.html#TauCeti.BrownModel.exists_coefficientDifferential_eq_and_basepointChangeComparison_add_eq), Layer 4's last item.
- **Representing chain systems and continuation maps** make the DG Morse complex an invariant. Over `ℤ` with orientations, they exist [in index difference at most two](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Stable/Broken/Representing.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.exists_isRepresenting_of_morseOrientation). [Continuation maps](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Continuation.html#TauCeti.IsAdaptedPseudoGradient.dgMorseComplexContinuationHom) do not depend on their chain systems up to homotopy, and homotopic maps [give chain-homotopic ones](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/DG/Parametrized.html#TauCeti.IsAdaptedPseudoGradient.dgMorseComplexParametrizedHomotopy).
- **Pontryagin–Thom shriek maps.** The shriek map of a framed submanifold is [the Thom collapse followed by the Thom isomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/PontryaginThom/ThomCollapse.html#TauCeti.TopCat.singularHomologyπ_comp_singularHomologyComplPreimageCoreIso_hom). It agrees with [the Poincaré-duality formula](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/PontryaginThom/Shriek.html#TauCeti.IsFramedTube.shriek_eq_singularCap_symm).

### Roadmap coverage

- **Done: Layers 2, 3, 4, 6 and 11.**
  - Layer 2 includes the fact that [the positive-length Moore loop map of a Hurewicz fibration is a Hurewicz fibration](https://taucetiproject.org/docs/TauCeti/Topology/PathSpace/Moore/LoopFibration.html#TauCeti.IsHurewiczFibration.posLengthMap).
  - Layer 6 includes [the completion of a Liouville domain](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/BoundaryCompletion.html#TauCeti.IsOutwardPointingField.exists_isLiouvilleCompletion) and [the graph construction behind Corollary E](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/Graph/Basic.html#TauCeti.IsLiouvilleDomain.exists_isMIntegralCurve_reebVectorField_of_kerDistribution_eq).
  - Layer 11 includes [the finite cover `T × K → G`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/UniversalCover/FiniteCover.html#TauCeti.UniversalCover.isCoveringMap_torusProdDerivedCover) and the fact that [`G` has the higher homotopy groups of `K`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/UniversalCover/HomotopyGroup.html#TauCeti.UniversalCover.bijective_homotopyGroupMap_derivedFactorMap).
- **Layers 0 and 1 are partial.**
  - Layer 0 lacks the inductive fundamental chain rel boundary for manifolds with corners.
  - Layer 1 has [mod-2 vanishing](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/ModTwoVanishing.html#TauCeti.isUniquelyTwoDivisible_homotopyGroup_of_subsingleton_singularHomology) and the Pontryagin–Thom interfaces. It lacks Palais's local triviality of evaluation `Diff(M) → M`. It is unclear whether Serre `E²` columns `0` and `1` above the bottom row are covered.
- **Layer 5 is partial.** It has DG Morse complexes, continuation maps and the fibration theorem on spheres. It lacks:
  - chain systems with broken trajectories beyond index difference two;
  - DG Umkehr maps;
  - the fibration theorem over a general base;
  - DG Morse homology of `𝓛Q`.
- **Layers 7–10 are partial.**
  - Layer 7 has energy, action, the Conley–Zehnder index, no-escape, and Floer/PSS complexes built from given counts, but no moduli spaces.
  - Layer 8 has the direct-limit algebra.
  - Layer 9 has the Viterbo twist only.
  - Layer 10 has Lemma 3.41, Propositions 5.11 and 5.13, and reductions of [Corollary D](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Cotangent/Bundle/Magnetic.html#TauCeti.CotangentBundle.exists_hasContractibleAlmostExistence_magneticSymplecticForm_of_symplecticForm) and [Corollary E](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Cotangent/Bundle/Cosphere/Graph.html#TauCeti.CotangentBundle.exists_one_lt_forall_exists_isMIntegralCurve_reebVectorField_cosphereBundle) to almost existence. It lacks Theorems L, M, A and C and the cotangent criterion.

## The frontier

- **Representing chain systems in every index difference** (Layer 5 item 1): the general case, and with it the fibration theorem over a general base, needs Layer 0's fundamental chains for manifolds with corners.
- **DG Umkehr maps** (Layer 5 item 3): Layer 10 needs `f_!` with DG coefficients and `f_* f_! = d · Id`. Only the singular-homology shriek maps exist.
- **Palais's evaluation bundle** (Layer 1 item 6): what remains is the local sections and the principal-bundle structure of evaluation over the orbit.
- **Floer moduli spaces** (Layer 7 item 2): the Floer complexes and PSS equivalences are ready to receive counts. Producing them needs compactness, transversality and gluing, and symplectic homology waits on this too.
- **The canonical grading** (Layer 9 item 1): the grading of Floer homology of `T*Q` and the shift comparison for `η_gr` remain.
