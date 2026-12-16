<!--tauceti-status:v1 {"roadmap":"DeformationAndDerivedPatchingAlgebra","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"I-adic Rees comparison (1.3), 1.4-1.6, 1.8, relative cotangent space and derivation duality (1.9), labelled kernel comparison (1.7), 1.10-1.17","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"residue-Tor rank comparison (3.1), Lescot's criterion (3.2), module CM flatness and fibre injection (3.3), and 3.4-3.15","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","remaining":"bounded-above minimal models and the residue rank formula in 7.3; sections 7.1-7.2 and 7.4-7.10","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"38ee146e486291853864b2ba04e24663b76b760415eb6c549af83e96cee5012f","roadmap":"DeformationAndDerivedPatchingAlgebra","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: DeformationAndDerivedPatchingAlgebra

This file documents the status of the DeformationAndDerivedPatchingAlgebra roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are partial. Layer 1 has graded and small-extension material and now the cotangent surjectivity criterion. Layer 3 has finite resolutions, depth and flat fibres, and Layer 7 has minimal complexes. Neither headline theorem, balanced module patching or the codimension inequality for perfect complexes, has been reached. Searches of the current tree found nothing for the patching and support layers (5, 8, 9).

### Named results

- **The cotangent criterion for surjectivity.** A map from a precomplete local ring to a Noetherian local ring that is onto the residue field is surjective exactly when its relative cotangent space `𝔪_B/(𝔪_B² + 𝔪_A B)` vanishes ([`IsLocalRing.surjective_iff_maximalIdeal_le_sup_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Surjective.html#IsLocalRing.surjective_iff_maximalIdeal_le_sup_map)). Its power-series form proves the roadmap's `seriesPresentation_surjective` under weaker hypotheses ([`MvPowerSeries.surjective_of_maximalIdeal_le_sup`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Surjective.html#MvPowerSeries.surjective_of_maximalIdeal_le_sup)).
- **Reduction modulo a regular element preserves projective dimension.** If `x` in the maximal ideal of a Noetherian local ring is regular on the ring and on a finite module `M`, then `pd_(R/x)(M/xM) = pd_R M` ([`projectiveDimension_quotient_smul_top`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/ProjectiveDimension.html#ModuleCat.projectiveDimension_quotient_smul_top)).
- **Minimal deformation retracts of bounded complexes.** A bounded cochain complex of finite projective modules over a local ring deformation-retracts onto a minimal complex of finite free modules in the same degrees ([`CochainComplex.exists_isMinimal_homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Minimal/Retract.html#CochainComplex.exists_isMinimal_homotopyEquiv)).
- **The flat-fibre criterion.** For local Noetherian `A → B → C` and a nonzero finite `C`-module `M`, `M` is `A`-flat with flat closed fibre exactly when `B` is `A`-flat and `M` is `B`-flat ([`flat_and_flat_fiber_iff_flat_base_and_flat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/Fiber/Basic.html#Module.Flat.flat_and_flat_fiber_iff_flat_base_and_flat)).
- **Factorisation into small extensions.** Every surjection of Artinian local `Λ`-algebras with nonzero kernel is a finite composite of small extensions ([`multiplicativeClosure_smallExtension`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/SmallExtension.html#TauCeti.Deformation.ArtinLocalAlg.multiplicativeClosure_smallExtension)).

### Notable definitions and infrastructure

- **Associated graded rings and modules.** The Rees quotient is identified with `gr_I R` ([`Ideal.ReesQuotient.equivAssociatedGraded`](https://taucetiproject.org/docs/TauCeti/RingTheory/ReesAlgebra/AssociatedGraded.html#Ideal.ReesQuotient.equivAssociatedGraded)). Every `I`-filtration has an associated graded module ([`Ideal.Filtration.AssociatedGraded`](https://taucetiproject.org/docs/TauCeti/RingTheory/Filtration/AssociatedGraded.html#Ideal.Filtration.AssociatedGraded)), and it is finite for stable filtrations. These are the inputs to the length recurrence and to Hilbert polynomials.
- **Minimal complexes and their rigidity.** A homotopy equivalence between minimal complexes of finite modules is already an isomorphism ([`isIso_hom_of_homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Minimal/Basic.html#HomologicalComplex.IsMinimal.isIso_hom_of_homotopyEquiv)). This is the uniqueness half of §7.3.
- **Power series presentations.** Over a complete Noetherian local target, lifts of cotangent generators define a surjection from a power series ring ([`MvPowerSeries.exists_surjective_ringHom_of_maximalIdeal_le_sup`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Surjective.html#MvPowerSeries.exists_surjective_ringHom_of_maximalIdeal_le_sup)). This is what the converse of §1.8, for towers of bounded cotangent dimension, and §1.11 both need.

### Roadmap coverage

**Layer 1** is partial.
- §§1.1–1.2 are done.
- §1.3 has associated graded modules. A Rees module for increasing filtrations, with `R_F M/zR_F M ≅ gr^F M`, also exists ([`TauCeti.ReesModule.quotShiftEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Filtration/Rees.html#TauCeti.ReesModule.quotShiftEquiv)), but the ordinary `I`-adic comparison and the homogeneous projections were not found.
- §1.7 has the small-extension factorisation, but not the labelled kernel comparison.
- §1.9 has the surjectivity criterion and the series presentation. It lacks the relative cotangent space as a vector space, its functoriality and the derivation duality.
- Nothing was found for §§1.4–1.6, 1.8 or 1.10–1.17.

**Layer 3** is partial.
- §3.1 has the depth inequalities, the associated-prime and syzygy bounds, and the regular-element reduction.
- §3.2 has the comparison showing that a regular local ring is a regular ring, but not Lescot's criterion.
- §3.3 has the flat-fibre equivalence, the free-fibre lift and the action adapter.
- §§3.4–3.15 show nothing under the roadmap's names.

**Layer 7** is partial: §7.3 has existence for bounded complexes, and uniqueness. **Layers 5, 8 and 9** are untouched. **Layers 2, 4 and 6** remain unassessed: supplier hull material exists, but the searches were too thin to settle them.

## The frontier

- **The rest of §1.9, then the §1.8 converse.** Define the relative cotangent space with its covariant map, quotient formula and `Der_A(B,k)` duality. The new surjectivity theorem then gives the complete Noetherian limit of a tower with bounded cotangent dimension.
- **The rest of §7.3.** Extend minimal representatives to bounded-above finite free complexes, and prove that the minimal ranks are `dim_k H^i(C ⊗ᴸ k)`.
- **The `I`-adic Rees-module comparison, then §§1.4–1.5.** After the comparison come the homogeneous kernel–cokernel sequence with its length recurrence, then initial ideals. These feed §3.11 and §4.1.
- **The rest of §3.1.** Identify minimal resolution ranks with residue `Tor` dimensions.
- **The rest of §3.3, and Lescot's criterion (§3.2).** §3.3 still needs module-level miracle flatness, the fibre injection criterion and `finiteProjectiveFaithful_of_equalDimensionDomains`. Lescot's criterion still needs stable cohomology and the homotopy Lie algebra machinery, which are substantial constructions.
