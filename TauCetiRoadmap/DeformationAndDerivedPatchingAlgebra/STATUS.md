<!--tauceti-status:v1 {"roadmap":"DeformationAndDerivedPatchingAlgebra","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"graded modules and the length recurrence (1.3-1.5), fibre products (1.7), labelled coefficient categories and completions (1.6, 1.8-1.16)","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"associated-prime depth bound (3.1), Lescot's criterion (3.2), rest of 3.3 flatness, and 3.4-3.15","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","remaining":"bounded-above minimal models, uniqueness and rank formula in 7.3; sections 7.1-7.2 and 7.4-7.10","state":"partial"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"}],"readme_sha":"04df9317a17115f09c3aaf16fd461a4ee6ad834545a0ff18ff914c08d950e2ee","roadmap":"DeformationAndDerivedPatchingAlgebra","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: DeformationAndDerivedPatchingAlgebra

This file documents the status of the DeformationAndDerivedPatchingAlgebra roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This is the roadmap's first report, and the evidence comes from one window. The early local algebra has begun in three places: the ordinary Rees and small-extension material of Layer 1, the depth and flat-fibre material of Layer 3, and minimal complexes in Layer 7. None of those layers is finished. This window shows no work on the presentation, patching, component or support layers (2, 4, 5, 6, 8, 9), and this report cannot say whether any of it predates the window. Neither headline theorem in the summary, balanced module patching or the codimension inequality for perfect complexes, has been reached.

### Named results

- **Minimal deformation retracts of bounded complexes**: a bounded cochain complex of finite projective modules over a local ring deformation-retracts onto a minimal complex of finite free modules in the same degrees ([`CochainComplex.exists_isMinimal_homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Minimal/Retract.html#CochainComplex.exists_isMinimal_homotopyEquiv)). This is the existence part of §7.3.
- **Factorisation into small extensions**: every surjection of Artinian local `Λ`-algebras with nonzero kernel is a finite composite of small extensions, which are exactly the surjections whose kernel is a minimal nonzero ideal ([`multiplicativeClosure_smallExtension`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/SmallExtension.html#TauCeti.Deformation.ArtinLocalAlg.multiplicativeClosure_smallExtension)).
- **The Rees quotient is the associated graded ring**: `R[It]/IR[It] ≅ gr_I R` as `R/I`-algebras, by the symbol map ([`Ideal.ReesQuotient.equivAssociatedGraded`](https://taucetiproject.org/docs/TauCeti/RingTheory/ReesAlgebra/AssociatedGraded.html#Ideal.ReesQuotient.equivAssociatedGraded)).
- **The flat-fibre criterion**: for local Noetherian `A → B → C` and a nonzero finite `C`-module `M`, `M` is `A`-flat with flat closed fibre exactly when `B` is `A`-flat and `M` is `B`-flat ([`Module.Flat.flat_and_flat_fiber_iff_flat_base_and_flat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/Fiber/Basic.html#Module.Flat.flat_and_flat_fiber_iff_flat_base_and_flat)).
- **The syzygy depth bound**: the `j`-th syzygy of a resolution by finite projectives has depth at least `min(depth R, depth M + j)`, with no assumption that the projective dimension is finite ([`inf_depth_add_le_depth_syzygy_of_projective`](https://taucetiproject.org/docs/TauCeti/RingTheory/Depth/Syzygy.html#TauCeti.ExactStructure.FiniteResolution.inf_depth_add_le_depth_syzygy_of_projective)).

### Notable definitions and infrastructure

- **Functoriality of Rees quotients**: a ring map with `I ≤ f⁻¹J` induces [`Ideal.ReesQuotient.map`](https://taucetiproject.org/docs/TauCeti/RingTheory/ReesAlgebra/Map.html#Ideal.ReesQuotient.map). This map is injective exactly when `Iⁿ ∩ f⁻¹(Jⁿ⁺¹) = Iⁿ⁺¹` for all `n`, and surjective for surjective `f`. This is the change-of-coefficients comparison of §1.2.
- **Kernels of null-homotopic idempotents**: [`HomotopyEquiv.ofKernel`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Homotopy.html#HomotopyEquiv.ofKernel) makes such a kernel a deformation retract. It is the disk-cancellation step behind the minimal-model theorem.
- **The effective action algebra**: [`Module.quotientAnnihilatorEquivRangeLsmul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Finiteness/Action.html#Module.quotientAnnihilatorEquivRangeLsmul) identifies `R/ann M` with the image of the action of `R` in base-linear endomorphisms. It is the finite-action adapter of §3.3, and it already yields finiteness, faithfulness and projectivity over a regular acting domain under dimension bounds.

### Roadmap coverage

Layer 1 is partial. §§1.1–1.2 (the Rees quotient, degree-one generation and coefficient change) and the small-extension factorisation of §1.7 have landed. The fibre products and split square-zero objects of §1.7 do not appear, and neither do §1.3 onward (graded modules, the length recurrence, initial ideals, labelled coefficient categories, completions). Layer 3 is partial. §3.1 has the syzygy depth bound, and §3.3 has the finite-action adapter, depth invariance along finite and surjective maps, the flat-fibre equivalence, the free closed-fibre lift and the projective-dimension bound for a regular closed fibre. Nothing from §3.2 or §§3.4–3.15 appears. Layer 7 is partial: §7.3 has the existence of minimal retracts for bounded complexes and nothing more. Layers 2, 4, 5, 6, 8 and 9 are unassessed: no work on them appears in this window, and there is no earlier report to consult.

## The frontier

- **The rest of §7.3**: extend minimal representatives from bounded to bounded-above finite free complexes. Prove that a homotopy equivalence of minimal complexes is an isomorphism, and that minimal ranks equal `dim_k H^i(C ⊗ᴸ k)`. Add the three-term splitting from residual exactness.
- **The rest of §3.3**: lift a fibre nonzerodivisor, prove the fibre injection criterion, and show that a Cohen–Macaulay module with additive dimensions over a regular base is flat. The landed projectivity theorem assumes a Cohen–Macaulay base domain. Whether it discharges the global Kisin-style target `finiteProjectiveFaithful_of_equalDimensionDomains` as stated is not established here.
- **The rest of §3.1**: the associated-prime depth bound `depth M ≤ dim A/p`, the residue-Tor rank comparison for minimal resolutions, and preservation of projective dimension on dividing by an element regular on both `A` and `M`.
- **§§1.3–1.5**: associated graded modules, the homogeneous kernel–cokernel length recurrence, and the initial-ideal correction theorem. These feed the Hilbert-polynomial work of §3.11 and the finiteness of §4.1.
- **Lescot's criterion (§3.2)**: still open. It needs the stable-cohomology comparison and the acyclic-closure enveloping algebra, both substantial constructions on their own.
