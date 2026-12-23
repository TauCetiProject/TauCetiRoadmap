<!--tauceti-status:v1 {"roadmap":"DeformationAndDerivedPatchingAlgebra","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3 homogeneous projections, §§1.4-1.6, labelled kernel comparison (1.7), 1.8, relative cotangent space and derivation duality (1.9), 1.10-1.17","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"residue-Tor rank comparison (3.1), Lescot's criterion (3.2), module miracle flatness and fibre injection (3.3), and 3.4-3.15","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","remaining":"bounded-above minimal representatives in 7.3; sections 7.1-7.2 and 7.4-7.10","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"2b27c5ba2c0da37d911f6aad02c921c2107e2a211ce0219fc8e4c4f7e91910ec","roadmap":"DeformationAndDerivedPatchingAlgebra","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: DeformationAndDerivedPatchingAlgebra

This file documents the status of the DeformationAndDerivedPatchingAlgebra roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are partial. Layer 1 has the graded material, small extensions and the cotangent surjectivity criterion. Layer 3 has finite resolutions, depth and flat fibres. In Layer 7, §7.3 on minimal complexes now lacks only bounded-above existence. Neither headline theorem has been reached: balanced module patching and the codimension inequality for perfect complexes are both open. Searches of the current tree found nothing for the patching and support layers (5, 8, 9).

### Named results

- **Minimal deformation retracts of bounded complexes** — a bounded cochain complex of finite projective modules over a local ring deformation-retracts onto a minimal complex of finite free modules in the same degrees ([`CochainComplex.exists_isMinimal_homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Minimal/Retract.html#CochainComplex.exists_isMinimal_homotopyEquiv)).
- **Residual splitting of three-term complexes** — over any local ring, take a complex `M → N → P` with `N` finite and `P` projective that is exact at `N` after reduction to the residue field. It is then exact at `N`, and the images of both maps are direct summands ([`LinearMap.exact_of_exact_lTensor_residueField`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/SplitExact.html#LinearMap.exact_of_exact_lTensor_residueField)). This is the §7.3 splitting criterion, proved without requiring finite free terms.
- **Minimal ranks are derived residual dimensions** — if a minimal free complex is homotopy equivalent to a K-flat complex `C`, its rank in degree `i` is `dim_k Hⁱ(C ⊗ᴸ k)` ([`finrank_X_eq_finrank_homology_derivedExtendScalars`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Minimal/Residue.html#HomologicalComplex.IsMinimal.finrank_X_eq_finrank_homology_derivedExtendScalars)).
- **The cotangent criterion for surjectivity** — let a map go from a precomplete local ring to a Noetherian local ring and be onto the residue field. It is surjective exactly when `𝔪_B ⊆ 𝔪_B² + 𝔪_A B` ([`IsLocalRing.surjective_iff_maximalIdeal_le_sup_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Surjective.html#IsLocalRing.surjective_iff_maximalIdeal_le_sup_map)). Its power-series form proves the roadmap's `seriesPresentation_surjective` under weaker hypotheses.
- **The flat-fibre criterion** — take local Noetherian `A → B → C` and a nonzero finite `C`-module `M`. Then `M` is `A`-flat with flat closed fibre exactly when `B` is `A`-flat and `M` is `B`-flat ([`flat_and_flat_fiber_iff_flat_base_and_flat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/Fiber/Basic.html#Module.Flat.flat_and_flat_fiber_iff_flat_base_and_flat)).

### Notable definitions and infrastructure

- **Associated graded rings and modules as Rees quotients.** The Rees quotient is identified with `gr_I R` ([`Ideal.ReesQuotient.equivAssociatedGraded`](https://taucetiproject.org/docs/TauCeti/RingTheory/ReesAlgebra/AssociatedGraded.html#Ideal.ReesQuotient.equivAssociatedGraded)). Likewise the Rees module of `Iⁿ N`, modulo `I`, is identified with `⨁ Iⁿ N ⧸ Iⁿ⁺¹ N`, compatibly with that ring identification ([`Ideal.ReesModuleQuotient.equivAssociatedGraded`](https://taucetiproject.org/docs/TauCeti/RingTheory/Filtration/ReesModule.html#Ideal.ReesModuleQuotient.equivAssociatedGraded)).
- **Minimal complexes and residual detection.** A complex over a local ring is minimal exactly when its reduction to the residue field has zero differentials ([`isMinimal_iff_extendScalars_residueField_d_eq_zero`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Minimal/Residue.html#HomologicalComplex.isMinimal_iff_extendScalars_residueField_d_eq_zero)). A homotopy equivalence between minimal complexes is an isomorphism. For bounded finite projective complexes, a residual quasi-isomorphism is realised by a homotopy equivalence.
- **Factorisation into small extensions.** Every surjection of Artinian local `Λ`-algebras with nonzero kernel is a finite composite of small extensions ([`multiplicativeClosure_smallExtension`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/SmallExtension.html#TauCeti.Deformation.ArtinLocalAlg.multiplicativeClosure_smallExtension)).

### Roadmap coverage

**Layer 1** is partial. §§1.1–1.2 are done. §1.3 is done except for the homogeneous projections and the check that `M = A` recovers the ring comparison. §1.7 has the small-extension factorisation but not the labelled kernel comparison. §1.9 has the surjectivity criterion and series presentations, but not the relative cotangent space as a vector space or its derivation duality. Nothing was found for §§1.4–1.6, 1.8 or 1.10–1.17.

**Layer 3** is partial. §3.1 has the depth inequalities, the syzygy bounds and invariance of projective dimension modulo a regular element, but not the residue-Tor rank comparison. §3.2 lacks Lescot's criterion. §3.3 has the flat-fibre equivalence but not module-level miracle flatness. §§3.4–3.15 show nothing under the roadmap's names.

**Layer 7** is partial. §7.3 has bounded existence, uniqueness, residual detection, the rank formula and three-term splitting, but not bounded-above existence. Nothing was found for §§7.1–7.2 or 7.4–7.10.

**Layers 5, 8 and 9** are untouched. **Layers 2, 4 and 6** remain unassessed: targeted searches found nothing under their names, but they were too thin to settle these layers.

## The frontier

- **Bounded-above minimal models (§7.3).** Extend the disk-cancellation to bounded-above finite free complexes to obtain `minimal_finiteFree_representative`. It is the last piece of §7.3.
- **The rest of §1.9, then the §1.8 converse.** Define the relative cotangent space with its functoriality, quotient formula and `Der_A(B,k)` duality. This is also what §2.1's minimal relative presentations need.
- **The homogeneous length recurrence (§1.4), then initial ideals (§1.5).** With both comparisons of §§1.1–1.3 in place, the next step is the kernel–cokernel sequence for multiplication by a degree-one element and its length identity. This feeds §3.11 and §4.1.
- **Residue-Tor ranks in §3.1.** Identify minimal resolution ranks with `dim_k Tor_j(M,k)`. This needs the native Tor comparison of §7.1, which has not been started.
- **The rest of §3.3, and Lescot's criterion (§3.2).** §3.3 still needs module-level miracle flatness and the fibre injection criterion.
