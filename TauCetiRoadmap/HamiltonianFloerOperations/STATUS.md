<!--tauceti-status:v1 {"roadmap":"HamiltonianFloerOperations","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the spherical support of the three-point Gromov-Witten classes (1.4), and checking the regrading covers every sign identity of 1.3","state":"partial"},{"id":"Layer 2","remaining":"stable domain charts","state":"partial"},{"id":"Layer 3","remaining":"stable domain charts and one compactness statement over all parameter faces of 3.4","state":"partial"},{"id":"Layer 4","remaining":"charts making the compactified pair-of-pants moduli a one-manifold with boundary; regular data and gluing on a manifold; tree exclusion; oriented moduli","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the parities behind the mod-two Leibniz rule and homotopy invariance; the oriented product; associativity","state":"partial"},{"id":"Layer 7","remaining":"the Morse quantum operation, the comparison family moduli and the comparison homotopy","state":"partial"},{"id":"Layer 8","remaining":"8.1-8.5 await the oriented product on a manifold; for CPn, identifying the incidence count 1 with the Gromov-Witten line count","state":"partial"}],"readme_sha":"c17b4c3d5d825a5897881b9a5241ca159de17261b22be47cbd45965ad43befa4","roadmap":"HamiltonianFloerOperations","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: HamiltonianFloerOperations

This file documents the status of the HamiltonianFloerOperations roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. A mod-two pair-of-pants product exists on a closed symplectic manifold, over the Novikov ring. On vector-space targets there are regular data, gluing and a mod-two unit cycle. The Leibniz rule, orientations, and regular data and gluing on a manifold are open, and Layer 5 has not begun.

### Named results

- **The mod-two pair-of-pants product on a manifold**: on a closed connected symplectic manifold, [rigid Floer pairs of pants counted class by class give a bilinear product of completed Floer chains over the Floer Novikov ring](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/PairOfPants/ModuliSpace/Count/Product.html#TauCeti.SmoothTwoForm.pairOfPantsProduct). Its counts are finite on a positively monotone target with nonnegative indices.
- **The index of the linearized Floer operator**: on a closed symplectic manifold, for a pair of pants converging to nondegenerate contractible orbits, [the operator is Fredholm of index 2c₁(A) + μ₁ + μ₂ − μ₀ − n](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/PairOfPants/ConleyZehnder/Linearization.html#TauCeti.Floer.IsPairOfPantsFrame.isFredholm_jetOperator_floerFrameConformalJetCoeff_and_index_eq).
- **Existence of regular data**: on a vector-space target, [data regular for every pair of pants exist](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/PairOfPants/Transversality/Existence.html#TauCeti.SymplecticForm.exists_perturbation_forall_surjective_floerConformalSobolevOperator_pairOfPants) arbitrarily close to given data. On a manifold, [finitely many Hamiltonian variations make the operator at one solution onto](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/PairOfPants/Transversality.html#TauCeti.Floer.IsPairOfPantsFrame.exists_surjective_coprod_frameHamiltonianVariationsOn).
- **Gromov–Floer compactness**: on a closed manifold, [Floer pairs of pants converge to broken configurations with bubble trees attached](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/PairOfPants/Compactness/BrokenLimit.html#TauCeti.SmoothTwoForm.IsNondegenerate.exists_pos_forall_exists_strictMono_levels_and_isAttachedBubbleTree_of_cylindrical). With nonnegative indices on a positively monotone manifold, those of index one break at most once without bubbling.
- **The mod-two unit chain is a cycle**: on a vector-space target, [the count of negative PSS planes is a cycle](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Plane/UnitChain/Gluing.html#TauCeti.SymplecticForm.floerMatrix_mulVec_pssUnitChain_eq_zero), and it is one at a maximum.

### Notable definitions and infrastructure

- **The compactified one-dimensional moduli of pairs of pants**: on a vector-space target, [the moduli space with its once-broken pairs of pants adjoined](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/PairOfPants/ModuliSpace/VectorSpace/Compactification.html#TauCeti.SymplecticForm.CompactifiedPairOfPantsSpace) is compact and Hausdorff in index one. With [the pairing of adjoined boundary points](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/AdjoinPoints.html#TauCeti.AdjoinPoints.even_natCard_of_boundary_eq), it is what the Leibniz parity needs.
- **Finitely many classes below each level**: [Floer pairs of pants below any area level represent only finitely many cap classes](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/PairOfPants/Energy/CapClass/Finite.html#TauCeti.SmoothTwoForm.IsNondegenerate.finite_setOf_pantsGlue_vsub_area_lt_of_floer). This is the support finiteness of §6.1, and it is tested on [the dense-period target S² × S² × S²](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Examples/Sphere/TripleProduct.html#TauCeti.Floer.DensePeriodExample.finite_setOf_pairOfPantsCount_ne_zero_and_area_lt_tripleSphere).
- **The ring of class-indexed counts**: counts satisfying the expected identities form a [cohomology ring](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Cap/Ring.html#TauCeti.Floer.cohomologyGRingOfCounts), and on it PSS is an [algebra isomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Cap/MultiplicativePSS.html#TauCeti.Floer.pssAlgEquivOfCounts).

### Roadmap coverage

- **Layer 1** is partial. The spherical support of the three-point Gromov–Witten classes (§1.4) is missing. Whether the regrading covers every sign identity of §1.3 is unchecked.
- **Layers 2 and 3** are partial. Every family of §3.4 has broken limits with attached sphere trees, but stable domain charts and a single compactness theorem over all parameter faces are missing.
- **Layer 4** is partial. On a vector-space target there are regular data, gluing both ways, broken ends of the moduli spaces, and a compact Hausdorff compactification of the index-one pair-of-pants moduli. Still missing: the charts that make that compactification a one-manifold with boundary, generic regular data and gluing on a manifold, geometric tree exclusion, and oriented moduli (§4.4).
- **Layer 5** is untouched.
- **Layer 6** is partial. The mod-two product exists on a manifold. On vector-space targets the unit chain is a cycle, while the Leibniz rule and homotopy invariance are reduced to parities of broken pairs of pants that are not yet proved. There is no oriented product and no associativity.
- **Layer 7** is partial: it is formal apart from compactness of the comparison spheres; the Morse quantum operation is missing.
- **Layer 8** is partial. The dense-period example of §8.6 is done for the rigid counts. §8.1–§8.5 need the oriented product.

## The frontier

- **Charts on the compactified pair-of-pants moduli**: the compact Hausdorff compactification and the broken ends of the moduli space are in place. Charting it as a one-manifold with boundary, as for [Floer trajectories](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Floer/Gluing/Compactification.html#TauCeti.SymplecticForm.exists_chartedSpace_compactifiedModuliSpace_boundary_eq), would give the even count behind the mod-two Leibniz rule. Paths of data need the same for homotopy invariance.
- **Generic regularity on a manifold**: regular data exist on vector-space targets and transversality at a single solution holds on a manifold. The manifold product's finiteness still assumes the index conditions that a global generic choice would supply.
- **Gluing on a manifold**: all nonlinear gluing is on vector-space targets.
- **Orientations and integral counts**: orientation transport exists on determinant lines, but the coherent orientations of the moduli spaces (§4.4) are needed before the signed counts over ℤ of §6.1.
- **The line count on ℂPⁿ**: rational curves are regular and the incidence class evaluates to 1. That count still has to be identified with the oriented Gromov–Witten count of GromovWittenTheory §3.1.
