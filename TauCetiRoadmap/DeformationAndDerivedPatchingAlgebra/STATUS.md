<!--tauceti-status:v1 {"roadmap":"DeformationAndDerivedPatchingAlgebra","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Rees-module comparison (1.3), length recurrence and initial ideals (1.4-1.5), labelled fibre-product kernels (1.7), labelled coefficients and completions (1.6, 1.8-1.16)","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"residue-Tor rank comparison (3.1), Lescot's criterion (3.2), module CM flatness and fibre injection (3.3), and 3.4-3.15","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","remaining":"bounded-above minimal models and the residue rank formula in 7.3; sections 7.1-7.2 and 7.4-7.10","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"ab335299fc4eb5aac8c06a2606767f369daf5c6b769289f8c79efca7c7d4699b","roadmap":"DeformationAndDerivedPatchingAlgebra","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: DeformationAndDerivedPatchingAlgebra

This file documents the status of the DeformationAndDerivedPatchingAlgebra roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the early layers are partial: the graded and small-extension material of Layer 1, finite resolutions, depth and flat fibres in Layer 3, and minimal complexes in Layer 7. Neither headline theorem, balanced module patching or the codimension inequality for perfect complexes, has been reached. A search of the current tree found nothing for the patching and support layers (5, 8, 9).

### Named results

- **Reduction modulo a regular element preserves projective dimension.** Let `x` in the maximal ideal of a Noetherian local ring be regular both on the ring and on a finite module `M`. Then `pd_(R/x)(M/xM) = pd_R M` ([`projectiveDimension_quotient_smul_top`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/ProjectiveDimension.html#ModuleCat.projectiveDimension_quotient_smul_top)). This is a §3.1 target.
- **Minimal deformation retracts of bounded complexes.** A bounded cochain complex of finite projective modules over a local ring deformation-retracts onto a minimal complex of finite free modules in the same degrees ([`CochainComplex.exists_isMinimal_homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Minimal/Retract.html#CochainComplex.exists_isMinimal_homotopyEquiv)).
- **The associated-prime depth bound.** For a finite module over a Noetherian local ring, `depth M ≤ dim R/p` for every associated prime `p` ([`depth_le_ringKrullDim_quotient_of_isAssociatedPrime`](https://taucetiproject.org/docs/TauCeti/RingTheory/Depth/Basic.html#IsLocalRing.depth_le_ringKrullDim_quotient_of_isAssociatedPrime)). Earlier reports listed it as open.
- **The flat-fibre criterion.** For local Noetherian `A → B → C` and a nonzero finite `C`-module `M`, `M` is `A`-flat with flat closed fibre exactly when `B` is `A`-flat and `M` is `B`-flat ([`flat_and_flat_fiber_iff_flat_base_and_flat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/Fiber/Basic.html#Module.Flat.flat_and_flat_fiber_iff_flat_base_and_flat)).
- **Factorisation into small extensions.** Every surjection of Artinian local `Λ`-algebras with nonzero kernel is a finite composite of small extensions ([`multiplicativeClosure_smallExtension`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/SmallExtension.html#TauCeti.Deformation.ArtinLocalAlg.multiplicativeClosure_smallExtension)).

### Notable definitions and infrastructure

- **Associated graded rings and modules.** The Rees quotient is identified with `gr_I R` ([`Ideal.ReesQuotient.equivAssociatedGraded`](https://taucetiproject.org/docs/TauCeti/RingTheory/ReesAlgebra/AssociatedGraded.html#Ideal.ReesQuotient.equivAssociatedGraded)), functorially and with an exact injectivity criterion. Every `I`-filtration has an associated graded module ([`Ideal.Filtration.AssociatedGraded`](https://taucetiproject.org/docs/TauCeti/RingTheory/Filtration/AssociatedGraded.html#Ideal.Filtration.AssociatedGraded)), which is finite for stable filtrations. Together they are the input for the length recurrence and for Hilbert polynomials.
- **Minimal complexes and their rigidity.** The predicate [`IsMinimal`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Minimal/Basic.html#HomologicalComplex.IsMinimal) says that the differentials land in the radical times their targets. A homotopy equivalence between minimal complexes of finite modules is already an isomorphism ([`isIso_hom_of_homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Minimal/Basic.html#HomologicalComplex.IsMinimal.isIso_hom_of_homotopyEquiv)). This is the uniqueness half of §7.3, which earlier reports listed as missing.
- **The effective action algebra.** [`Module.quotientAnnihilatorEquivRangeLsmul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Finiteness/Action.html#Module.quotientAnnihilatorEquivRangeLsmul) identifies `R/ann M` with the image of `R` in the endomorphisms. It is the finite-action adapter of §3.3.

### Roadmap coverage

**Layer 1** is partial. §§1.1–1.2 are done. §1.3 has graded modules but not the Rees-module comparison or the homogeneous projections. §1.7 has the small-extension factorisation, and supplier fibre products exist, but the labelled kernel comparison was not found. Nothing appears from §1.4 onward: the length recurrence, initial ideals, labelled coefficients and completions.

**Layer 3** is partial.
- §3.1 has the short-exact depth inequalities, the associated-prime bound, the syzygy bound and now the regular-element reduction. The residue-Tor rank comparison for minimal resolutions was not found.
- §3.2 has the prime-localization comparison: a regular local ring is a regular ring ([`isRegularRing_of_isRegularLocalRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.html#TauCeti.isRegularRing_of_isRegularLocalRing)). Lescot's criterion and its prerequisites were not found.
- §3.3 has the flat-fibre equivalence, the free-fibre lift, the regular-fibre projective-dimension bound and the action adapter. Ring-level miracle flatness also exists ([`flat_of_isCohenMacaulay`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/MiracleFlatness.html#TauCeti.Algebra.flat_of_isCohenMacaulay)).
- §§3.4–3.15 show nothing under the roadmap's names. Hilbert–Samuel series exist in the tree, but it is unclear whether they amount to §3.11.

**Layer 7** is partial: §7.3 has existence for bounded complexes and uniqueness. **Layers 5, 8 and 9** are untouched. Searches for balanced presentations, module patching, Tor amplitude and the codimension inequality found nothing. **Layers 2, 4 and 6** remain unassessed: the tree holds supplier hull material, but these searches were too thin to settle them.

## The frontier

- **The rest of §7.3.** Extend minimal representatives to bounded-above finite free complexes, and prove that the minimal ranks are `dim_k H^i(C ⊗ᴸ k)`.
- **The Rees-module comparison, then §§1.4–1.5.** Next come the homogeneous kernel–cokernel sequence with its length recurrence, then homogeneous generators and initial-ideal correction. These feed §3.11 and §4.1.
- **The rest of §3.1.** This means the resolution comparison identifying minimal ranks with residue `Tor` dimensions, and the corollary that a nonzero submodule of a module of depth `e` has support dimension at least `e`.
- **The rest of §3.3.** This means the module-level flatness theorem for a Cohen–Macaulay module with additive dimensions over a regular base, the fibre injection criterion, and the lift of a fibre nonzerodivisor for modules. It also includes the global target `finiteProjectiveFaithful_of_equalDimensionDomains`.
- **Lescot's criterion (§3.2).** It still needs the Koszul converse for regular sequences, stable cohomology, and the enveloping algebra of the homotopy Lie algebra of an acyclic closure. Each of these is a substantial construction.
