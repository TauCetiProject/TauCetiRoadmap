<!--tauceti-status:v1 {"roadmap":"DeformationAndDerivedPatchingAlgebra","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"I-adic Rees comparison (1.3), 1.4-1.6, 1.8, relative cotangent space and derivation duality (1.9), labelled kernel comparison (1.7), 1.10-1.17","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"residue-Tor rank comparison (3.1), Lescot's criterion (3.2), module CM flatness and fibre injection (3.3), and 3.4-3.15","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","remaining":"bounded-above minimal models and three-term splitting in 7.3; sections 7.1-7.2 and 7.4-7.10","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"735de0a1a31954546c0ba6443a6cc56540609469209d9c04e603cdef301033e8","roadmap":"DeformationAndDerivedPatchingAlgebra","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: DeformationAndDerivedPatchingAlgebra

This file documents the status of the DeformationAndDerivedPatchingAlgebra roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are partial: Layer 1 (graded material, small extensions, the cotangent surjectivity criterion), Layer 3 (finite resolutions, depth, flat fibres) and Layer 7, whose §7.3 on minimal complexes now lacks only the bounded-above case and a three-term splitting lemma. Neither headline theorem, balanced module patching or the codimension inequality for perfect complexes, has been reached. Searches of the current tree found nothing for the patching and support layers (5, 8, 9).

### Named results

- **Minimal deformation retracts of bounded complexes** — a bounded cochain complex of finite projective modules over a local ring deformation-retracts onto a minimal complex of finite free modules in the same degrees ([`CochainComplex.exists_isMinimal_homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Minimal/Retract.html#CochainComplex.exists_isMinimal_homotopyEquiv)).
- **Minimal ranks are derived residual dimensions** — if a minimal free complex is homotopy equivalent to a K-flat complex `C`, its rank in degree `i` is `dim_k Hⁱ(C ⊗ᴸ k)`, the rank formula of §7.3 ([`finrank_X_eq_finrank_homology_derivedExtendScalars`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Minimal/Residue.html#HomologicalComplex.IsMinimal.finrank_X_eq_finrank_homology_derivedExtendScalars)).
- **The cotangent criterion for surjectivity** — a map from a precomplete local ring to a Noetherian local ring that is onto the residue field is surjective exactly when `𝔪_B ⊆ 𝔪_B² + 𝔪_A B` ([`IsLocalRing.surjective_iff_maximalIdeal_le_sup_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Surjective.html#IsLocalRing.surjective_iff_maximalIdeal_le_sup_map)). Its power-series form proves the roadmap's `seriesPresentation_surjective` under weaker hypotheses.
- **The flat-fibre criterion** — for local Noetherian `A → B → C` and a nonzero finite `C`-module `M`, `M` is `A`-flat with flat closed fibre exactly when `B` is `A`-flat and `M` is `B`-flat ([`flat_and_flat_fiber_iff_flat_base_and_flat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/Fiber/Basic.html#Module.Flat.flat_and_flat_fiber_iff_flat_base_and_flat)).
- **Factorisation into small extensions** — every surjection of Artinian local `Λ`-algebras with nonzero kernel is a finite composite of small extensions ([`multiplicativeClosure_smallExtension`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/SmallExtension.html#TauCeti.Deformation.ArtinLocalAlg.multiplicativeClosure_smallExtension)).

### Notable definitions and infrastructure

- **Minimal complexes and residual detection.** A complex over a local ring is minimal exactly when its reduction to the residue field has zero differentials ([`isMinimal_iff_extendScalars_residueField_d_eq_zero`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Minimal/Residue.html#HomologicalComplex.isMinimal_iff_extendScalars_residueField_d_eq_zero)). A homotopy equivalence between minimal complexes is an isomorphism, and for bounded finite projective complexes a residual quasi-isomorphism is realised by a homotopy equivalence.- **Associated graded rings and modules.** The Rees quotient is identified with `gr_I R` ([`Ideal.ReesQuotient.equivAssociatedGraded`](https://taucetiproject.org/docs/TauCeti/RingTheory/ReesAlgebra/AssociatedGraded.html#Ideal.ReesQuotient.equivAssociatedGraded)), and every `I`-filtration has an associated graded module, which is finite when the filtration is stable. These are the inputs to the length recurrence and to Hilbert polynomials.
- **Power series presentations.** Over a complete Noetherian local target, lifts of cotangent generators define a surjection from a power series ring ([`MvPowerSeries.exists_surjective_ringHom_of_maximalIdeal_le_sup`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Surjective.html#MvPowerSeries.exists_surjective_ringHom_of_maximalIdeal_le_sup)), as the converse of §1.8 and §1.11 both need.

### Roadmap coverage

**Layer 1** is partial. §§1.1–1.2 are done. §1.3 has associated graded modules and a Rees module for increasing filtrations, but not the `I`-adic Rees comparison or the homogeneous projections. §1.7 has the small-extension factorisation but not the labelled kernel comparison. §1.9 has the surjectivity criterion and series presentations, but not the relative cotangent space as a vector space or its derivation duality. Nothing was found for §§1.4–1.6, 1.8 or 1.10–1.17.

**Layer 3** is partial. §3.1 has the depth inequalities, the associated-prime and syzygy bounds, and reduction of projective dimension modulo a regular element ([`projectiveDimension_quotient_smul_top`](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/ProjectiveDimension.html#ModuleCat.projectiveDimension_quotient_smul_top)), but not the residue-Tor rank comparison. §3.2 lacks Lescot's criterion. §3.3 has the flat-fibre equivalence and the free-fibre lift. §§3.4–3.15 show nothing under the roadmap's names.

**Layer 7** is partial. §7.3 has existence for bounded complexes, uniqueness, residual detection and the rank formula. Nothing was found for §§7.1–7.2 or 7.4–7.10. **Layers 5, 8 and 9** are untouched. **Layers 2, 4 and 6** remain unassessed: some supplier hull material exists, but the searches were too thin to settle them.

## The frontier

- **Bounded-above minimal models (§7.3).** Extend the disk-cancellation to bounded-above finite free complexes, which gives `minimal_finiteFree_representative`. Then prove the three-term splitting criterion for `F⁰ → F¹ → F²` over an arbitrary local ring. The rank formula already covers any minimal model once it exists.
- **The rest of §1.9, then the §1.8 converse.** Define the relative cotangent space with its functoriality, quotient formula and `Der_A(B,k)` duality. The surjectivity criterion then gives the complete Noetherian limit of a tower with bounded cotangent dimension.
- **The `I`-adic Rees-module comparison, then §§1.4–1.5.** Next come the homogeneous kernel–cokernel sequence with its length recurrence, then initial ideals. These feed §3.11 and §4.1.
- **Residue-Tor ranks in §3.1.** Identify minimal resolution ranks with `dim_k Tor_j(M,k)`. This needs the native Tor comparison of §7.1, which has not been started.
- **The rest of §3.3, and Lescot's criterion (§3.2).** §3.3 still needs module-level miracle flatness and the fibre injection criterion. Lescot's criterion needs stable cohomology and homotopy Lie algebra machinery, which are substantial constructions.
