<!--tauceti-status:v1 {"roadmap":"DGFloer","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the inductive fundamental chain rel boundary for compact manifolds with corners","state":"partial"},{"id":"Layer 1","remaining":"Serre E2 rows q \u003e 0 and cubical transport, shriek maps as Pontryagin-Thom collapses, the fundamental-class formula","state":"partial"},{"id":"Layer 2","remaining":"loop maps of Hurewicz fibrations on positive-duration Moore loops","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"full cellular and basepoint-change comparisons of Brown's cocycle, disconnected CW complexes","state":"partial"},{"id":"Layer 5","remaining":"Morse trajectory chains, the Barraud-Cornea cocycle, DG Morse homology and Umkehr maps, the Morse fibration theorem, free loops","state":"partial"},{"id":"Layer 6","remaining":"the completion of an abstract Liouville domain and Corollary E's graph construction","state":"partial"},{"id":"Layer 7","remaining":"Conley-Zehnder index, compactness, transversality and gluing, orientations, the Floer complex, symplectic homology, branches 7.C, 7.G, 7.T","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"the w2 sign and eta0, the canonical grading, classical Viterbo with local coefficients, Theorem K","state":"partial"},{"id":"Layer 10","remaining":"Theorems L and M, the cotangent criterion, the rest of Proposition 5.11, Theorems A and C, Corollaries D and E","state":"partial"},{"id":"Layer 11","remaining":"the finite cover T x K to G, finiteness of Z(K), and the torus criterion","state":"partial"}],"readme_sha":"de1223262deeac32c5823a4710c588791332570d3cd6cd0ca3ed628f050b2040","roadmap":"DGFloer","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: DGFloer

This file documents the status of the DGFloer roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 is complete. Layer 5 now has the fibration theorem in Brown's CW model, but no Morse trajectory spaces. Layers 0–2 and 4 are far along. Layers 6, 7, 9, 10 and 11 are partial, and Layer 8 has not begun.

### Named results

- **Brown's fibration theorem**: for a Hurewicz fibration over a path-connected base, [the twisted complex of a Brown model with coefficients in the fibre's DG local system computes the homology of the total space](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/BaseChange.html#TauCeti.BrownModel.quasiIso_fibrationComparisonCochainMap_of_isHurewiczFibration). Over a CW base, its index spectral sequence is [the Serre spectral sequence](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/SpectralSequence/Fibration.html#TauCeti.brownModelFibrationSerreSpectralSequenceIso) (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/11876).
- **Brown's semi-free model**: [the chains on the based path space of any CW complex have a semi-free model over the loop chains with one generator per cell](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/SemifreeModel.html#TauCeti.exists_semifreeModel_pathFromChain).
- **Mod-two vanishing** (Serre): [a simply connected space with the mod-2 homology of a point has uniquely 2-divisible homotopy groups](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/ModTwoVanishing.html#TauCeti.isUniquelyTwoDivisible_homotopyGroup_of_subsingleton_singularHomology).
- **Proposition 5.13** (Barraud–Damian–Humilière–Oancea): for `φ : S → X` and `π : X → Q`, with `S` and `Q` closed oriented manifolds and `π ∘ φ` of degree `d`, [the kernel of the shriek map `π_!` is `d`-torsion](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Shriek/Lefschetz.html#TauCeti.HomologicalOrientation.zsmul_eq_zero_of_shriekIntoRel_eq_zero).
- **Proposition 6.3** (Hofer–Zehnder, Struwe): [a finite `π₁`-sensitive capacity gives contractible almost existence on regular levels](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Capacity/AlmostExistence.html#TauCeti.SmoothTwoForm.IsNondegenerate.hasContractibleAlmostExistence_of_contractibleHZCapacity_ne_top).

### Notable definitions and infrastructure

- **Brown models** [`BrownModel`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel.html#TauCeti.BrownModel): a semi-free twisting cocycle with a quasi-isomorphism to the based path chains. They now carry the fibration theorem and Proposition 2.6.
- **Twisting chain systems** [`TwistingChainSystem`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Cubical/MonoidAlgebra/TwistingChainSystem.html#TauCeti.TwistingChainSystem): chains on abstract moduli spaces satisfying the twisting equation. They exist and are unique up to homotopy once fundamental chains are supplied.
- **Shriek maps of closed oriented manifolds** [`shriek`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Shriek.html#TauCeti.HomologicalOrientation.shriek): `D ∘ f^* ∘ D⁻¹` on singular homology, with Lefschetz-duality variants, satisfying [`f_* ∘ f_! = deg f · id`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Shriek.html#TauCeti.HomologicalOrientation.map_shriek_eq_degree_smul).

### Roadmap coverage

Layer 3 is done and Layer 8 is untouched. The rest are partial:

- **Layer 0** has its three checks (interval, square, `[0, 1] ⊔ S¹`) and the product and disjoint-union rules for fundamental chains. It lacks the inductive theorem for manifolds with corners.
- **Layer 1** has Hurewicz in degree one, mod-two vanishing, the Serre spectral sequence over any base and its `E²` bottom row as [`Hₙ(C, D; H₀(F))`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Fibration/FiberComponents/SecondPage.html#TauCeti.TopCat.serreSpectralSequenceSecondPageXIsoTwistedHomology). It lacks the full `E²` identification and its cubical transport, and the identification of shriek maps with the Pontryagin–Thom collapse.
- **Layer 2** lacks the loop maps of Hurewicz fibrations on positive-duration Moore loops.
- **Layer 4** has Brown's model for every CW complex, its uniqueness, its derived tensor product and the cellular boundary formula modulo the next skeleton down. It lacks the full cellular and basepoint-change comparisons and the disconnected case.
- **Layer 5** has the fibration theorem, its spectral-sequence comparison and direct maps, all for Brown models. It also has Propositions 2.5–2.6 and Lemma 2.9 with local coefficients. It has no trajectory spaces, Barraud–Cornea cocycle, DG Morse homology or free loops.
- **Layer 6** lacks the completion of an abstract Liouville domain and Corollary E's graph construction.
- **Layer 7** has the energy identity, action functional, PSS data, torsion of two-periodic complexes, and the algebra of spectral invariants and convergent direct limits. It has no moduli spaces or Floer complex.
- **Layer 9** has only the orientation factor of `η₀`.
- **Layer 10** has the degree-zero case of Proposition 5.11 and Proposition 5.13.
- **Layer 11** has Weyl's theorem, Cartan detection, the aspherical-quotient criterion and the lattice step, but not the finite cover.

The records of the last two windows are truncated, so some layers may stand further along than stated.

## The frontier

- **Fundamental chains rel boundary** (Layer 0): the checks and the product and sum rules are in. The induction for manifolds with corners remains; with HeegaardFloer's Lane M it unlocks the Morse form of the fibration theorem.
- **The full Serre `E²` page** (Layer 1 item 2): only the row `q = 0` is identified. The rows `H_p(B; H_q(F))` and the cubical transport remain.
- **Brown's cocycle comparisons** (Layer 4): the cellular boundary formula holds modulo the `(n − 1)`-skeleton. The full cellular and basepoint-change comparisons and the disconnected case remain.
- **The torus criterion** (Layer 11): the finite cover `T × K → G` still needs the universal cover as `ℝʳ × K` and finiteness of `Z(K)`.
- **Shriek maps as collapses** (Layer 1 item 5): identify the Poincaré-duality shriek map with the Pontryagin–Thom collapse and prove the fundamental-class formula.
