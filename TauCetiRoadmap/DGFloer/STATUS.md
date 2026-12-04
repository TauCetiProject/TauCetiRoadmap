<!--tauceti-status:v1 {"roadmap":"DGFloer","to_sha":"7b3ce440d4b5527d402e3419c7119c83820ceca3","ts":"2026-12-03T17:31:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"cubical fundamental chains rel boundary of manifolds with corners","state":"partial"},{"id":"Layer 1","remaining":"the Serre E2 identification and its cubical transport, identifying shriek maps with the Pontryagin-Thom collapse, the fundamental-class formula","state":"partial"},{"id":"Layer 2","remaining":"loop maps of Hurewicz fibrations on positive-duration Moore loops","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"cellular and basepoint-change comparisons of Brown's cocycle, the twisted-complex comparison, disconnected CW complexes","state":"partial"},{"id":"Layer 5","remaining":"Morse trajectory spaces and their representing chains, independence of choices, DG Morse homology, the fibration theorem, free loops","state":"partial"},{"id":"Layer 6","remaining":"the completion of an abstract Liouville domain and Corollary E's graph construction","state":"partial"},{"id":"Layer 7","remaining":"Conley-Zehnder index, compactness, transversality and gluing, orientations, the Floer complex, symplectic homology, branches 7.C, 7.G, 7.T","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"the w2 sign and eta0, the canonical grading, classical Viterbo with local coefficients, Theorem K","state":"partial"},{"id":"Layer 10","remaining":"Theorems L and M, the cotangent criterion, the rest of Proposition 5.11, Theorems A and C, Corollaries D and E","state":"partial"},{"id":"Layer 11","remaining":"the finite cover T x K to G, finiteness of Z(K), and the torus criterion","state":"partial"}],"readme_sha":"de1223262deeac32c5823a4710c588791332570d3cd6cd0ca3ed628f050b2040","roadmap":"DGFloer","to_sha":"7b3ce440d4b5527d402e3419c7119c83820ceca3"}-->
# Status: DGFloer

This file documents the status of the DGFloer roadmap up until `7b3ce44` (2026-12-03T17:31:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 is complete. Layer 4's Brown resolution exists for every CW complex but lacks its comparisons, and Layers 0–2 are far along. Layer 10 now has Proposition 5.13 beside the degree-zero case of Proposition 5.11. Layers 5, 6, 7, 9 and 11 are partial, and Layer 8 has not begun.

### Named results

- **Basepoint change is a derived equivalence**: for points joined by a path, [tensoring with the Moore path chains in each direction gives inverse equivalences of derived categories](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/Equivalence.html#TauCeti.tensorPathChainLocalizedEquivalence).
- **Brown's semi-free model**: [the chains on the based path space of any CW complex have a semi-free model over the loop chains with one generator per cell](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/SemifreeModel.html#TauCeti.exists_semifreeModel_pathFromChain).
- **Mod-two vanishing** (Serre): [a simply connected space with the mod-2 homology of a point has uniquely 2-divisible homotopy groups](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/ModTwoVanishing.html#TauCeti.isUniquelyTwoDivisible_homotopyGroup_of_subsingleton_singularHomology), with no finiteness hypothesis.
- **Proposition 5.13** (Barraud–Damian–Humilière–Oancea): for `φ : S → X` and `π : X → Q`, with `S` and `Q` closed oriented manifolds and `π ∘ φ` of degree `d`, [the kernel of the shriek map `π_!` is `d`-torsion](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Shriek/Lefschetz.html#TauCeti.HomologicalOrientation.zsmul_eq_zero_of_shriekIntoRel_eq_zero).
- **Proposition 6.3** (Hofer–Zehnder, Struwe): [a finite `π₁`-sensitive capacity gives contractible almost existence on regular levels](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Capacity/AlmostExistence.html#TauCeti.SmoothTwoForm.IsNondegenerate.hasContractibleAlmostExistence_of_contractibleHZCapacity_ne_top).

### Notable definitions and infrastructure

- **Brown models** [`BrownModel`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel.html#TauCeti.BrownModel): a semi-free twisting cocycle with a quasi-isomorphism to the based path chains, the input to Layer 5's derived-coefficient comparisons.
- **Twisting chain systems** [`TwistingChainSystem`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Cubical/MonoidAlgebra/TwistingChainSystem.html#TauCeti.TwistingChainSystem): chains on abstract moduli spaces satisfying the twisting equation. They exist and are unique up to homotopy once fundamental chains are supplied.
- **Shriek maps of closed oriented manifolds** [`shriek`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Shriek.html#TauCeti.HomologicalOrientation.shriek): the map `D ∘ f^* ∘ D⁻¹` on singular homology, built from Poincaré duality, with Lefschetz-duality variants for collared boundaries. They satisfy [`f_* ∘ f_! = deg f · id`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Shriek.html#TauCeti.HomologicalOrientation.map_shriek_eq_degree_smul), the identity Proposition 5.13 rests on.

### Roadmap coverage

Layer 3 is done and Layer 8 is untouched. The rest are partial:

- **Layer 0** lacks cubical fundamental chains rel boundary for manifolds with corners.
- **Layer 1** has the degree-one Hurewicz isomorphism, mod-two vanishing, the `Diff(M)` evaluation bundle and the cubical Serre sequence up to its first page. It lacks the `E²` identification and its cubical transport. Shriek maps now exist through Poincaré duality, but they are not yet identified with the Pontryagin–Thom collapse, and the fundamental-class formula is missing.
- **Layer 2** lacks the loop maps of Hurewicz fibrations on positive-duration Moore loops.
- **Layer 4** has Brown's model for every CW complex, its uniqueness and its derived tensor product. It lacks the cellular and basepoint-change comparisons of Brown's cocycle and the disconnected case.
- **Layer 5** has abstract representing, continuation and parametrized chain systems, but no Morse trajectory spaces.
- **Layer 6** has Proposition 6.3 and the contact-type step. It lacks the completion of an abstract Liouville domain and the graph construction for Corollary E.
- **Layer 7** has the energy identity, the action functional, PSS data and the algebraic torsion of two-periodic complexes, but no moduli spaces or Floer complex.
- **Layer 9** has only the [orientation twist on free loops](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Orientation/Twist.html#TauCeti.VectorBundleOrientationCover.freeLoopOrientationTwist), one factor of `η₀`.
- **Layer 10** has the degree-zero case of Proposition 5.11 and Proposition 5.13.
- **Layer 11** has Weyl's theorem, the [Cartan detection theorem](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/CartanThreeForm.html#ContMDiffMonoidMorphism.not_nullhomotopic_of_lie_eq_of_apply_ne_zero), the [aspherical-quotient criterion](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/EilenbergMacLane/ClosedManifold.html#Subgroup.isAspherical_quotient_iff_subsingleton) for `(A × K)/Γ` and the lattice step of item 1, but not the finite cover itself.

The latest window's record is truncated, so the DG local system, Floer and symplectic layers may stand further along than stated.

## The frontier

- **The torus criterion** (Layer 11): the vector part of `Γ` spans `ℝʳ`. What remains is to identify the universal cover with `ℝʳ × K` for compact simply connected `K` and show that `Z(K)` is finite. That gives the finite cover `T × K → G` and then `isAspherical_iff_exists_continuousMulEquiv_torus`.
- **Shriek maps as collapses** (Layer 1 item 5): the Poincaré-duality shriek map exists. It still has to be identified with the Pontryagin–Thom collapse followed by the Thom isomorphism, and the formula `[M] ⌢ c^*u_k = (−1)^{nk} i_*[N]` proved.
- **Brown's cocycle comparisons** (Layer 4): the model exists for every CW complex. Its cellular, basepoint-change and twisted-complex comparisons and the disconnected case remain.
- **Fundamental chains rel boundary** (Layer 0): with HeegaardFloer's Lane M moduli spaces, the missing input for representing chain systems of Morse trajectories (Layer 5).
- **The Viterbo twist `η₀`** (Layer 9 item 1): the orientation factor is in. The sign from `w₂` waits on CharacteristicClasses.
