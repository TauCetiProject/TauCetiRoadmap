<!--tauceti-status:v1 {"roadmap":"PotentialModularityAndCompatibleSystems","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.15 L-functions beyond the archimedean factors, and §§1.1–1.14, 1.16–1.22; all need the shared compatible-system carrier","state":"partial"},{"id":"Layer 2","remaining":"torsor form of 2.5a, the tensor identification and J(F) compactness in 2.7, Skolem data, rigidified Picard sheaves, 2.8–2.13 and 2.15–2.23","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"bb603cca78b14af0db4f86d9f63d5ad69807c205387d6720251c2ca7a47ec662","roadmap":"PotentialModularityAndCompatibleSystems","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: PotentialModularityAndCompatibleSystems

This file documents the status of the PotentialModularityAndCompatibleSystems roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have begun. Layer 2 has the approximation and unit-compactness inputs to Moret–Bailly's theorem, and linear disjointness through towers. Layer 1 has the archimedean Gamma factors and root numbers of §1.15. No layer is complete, and Layers 3–13 are untouched.

### Named results

- **Additive strong approximation away from one place.** Let K be a number field and w any place, finite or infinite. Some element of K lies in prescribed nonempty local opens at finitely many places and is integral at every other finite place except w ([`exists_forall_algebraMap_mem_and_forall_norm_le_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Approximation/Strong.html#TauCeti.GlobalNumberFields.exists_forall_algebraMap_mem_and_forall_norm_le_one)).
- **Strong approximation for finite modules.** A finite module over the S-integers is dense in the product of its scalar extensions to the completions away from w ([`denseRange_one_tmul_integer_pi`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Approximation/Strong.html#TauCeti.GlobalNumberFields.denseRange_one_tmul_integer_pi)). The same holds over a holomorphy ring of a function field ([`denseRange_one_tmul_holomorphyRing_pi`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Consequences/StrongApproximation.html#TauCeti.Place.denseRange_one_tmul_holomorphyRing_pi)).
- **Compactness of the unit quotient.** Take a function field over a finite constant field. The product of the local unit groups at a finite set T is compact modulo the units of 𝒪_S, whenever some place lies in neither S nor T ([`compactSpace_quotient_range_holomorphyRingUnitsToPiCompletion`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/HolomorphyRing/CompactUnitQuotient.html#TauCeti.compactSpace_quotient_range_holomorphyRingUnitsToPiCompletion)). The same holds for a family of finite extensions, modulo the units of all their integral closures and the diagonal local units at T ([`compactSpace_quotient_pi_range_sup_range_piCompletionUnitsExtension`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/HolomorphyRing/CompactUnitQuotient.html#TauCeti.compactSpace_quotient_pi_range_sup_range_piCompletionUnitsExtension)). This is the boundary-algebra quotient of §2.7, in its product-of-completions form.
- **The archimedean factor of pure Hodge data.** Take Hodge multisets of weight w over a number field. The product ∏_{v|∞} L_v(s) does not depend on the embedding chosen at each place and has no zeros on Re s > w/2. It agrees with BLGGT's quotient formula wherever Γ_ℂ(s − w/2) ≠ 0 ([`archimedeanGammaFactor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/GammaFactor/Hodge.html#TauCeti.LFunctions.archimedeanGammaFactor)). The root number comes with it ([`archimedeanRootNumber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/GammaFactor/Hodge.html#TauCeti.LFunctions.archimedeanRootNumber)).
- **Linear disjointness through a tower.** Take C ⊆ B ⊆ A, with A and D linearly disjoint over C. Then A and BD are linearly disjoint over B ([`extendScalars_adjoin`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/LinearDisjoint.html#IntermediateField.LinearDisjoint.extendScalars_adjoin)), and A ∩ BD = B ([`inf_sup_eq_of_le`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/LinearDisjoint.html#IntermediateField.LinearDisjoint.inf_sup_eq_of_le)).

### Notable definitions and infrastructure

- **Density under base change.** If R is dense in a product of topological R-algebras, then a finite R-module is dense in the product of its scalar extensions ([`DenseRange.pi_one_tmul`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/DenseBaseChange.html#DenseRange.pi_one_tmul)).
- **Split Frobenius-generating primes force disjointness.** Suppose an extension is completely split at primes whose Frobenius elements generate Gal(D/K). Then it is linearly disjoint from D ([`linearDisjoint_of_closure_isArithFrobAt_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SplitsCompletely/LinearDisjoint.html#IntermediateField.linearDisjoint_of_closure_isArithFrobAt_eq_top)). This is the field-theoretic comparison of §2.13.
- **The semilocal decomposition** F_P ⊗_F F′ ≅ ∏_{P′|P} F′_{P′} at a place of a function field ([`completionSemilocalEquiv`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Place/Completion/Semilocal.html#TauCeti.Place.completionSemilocalEquiv)). It is the per-place step for identifying R_Z ⊗_R K_Σ with a product of completions.

### Roadmap coverage

Layer 1 is partial, and only in §1.15. The archimedean L-factors, the root numbers and the real-place multiplicities are done, as functions of Hodge data. The partial, full and completed L-functions are not done, and neither is any of §§1.1–1.14 or §§1.16–1.22. These all need the shared compatible-system carrier, which the tree does not contain.

Layer 2 is partial:
- §2.5a is done except for the torsor form.
- §2.7 has the compact unit quotient, and the boundary-algebra quotient over products of integral closures. The tensor identification is missing, and so is the compactness of the generalized Jacobian's local points.
- §2.14 is done. §2.13's comparison lemma is present without the supplier theorem it compares.
- §§2.1–2.6, §2.8 and the remaining field-selection refinements have not started.

Layers 3–13 are untouched.

## The frontier

- **Finish §2.7's unit quotients.** Identify R_Z ⊗_R K_Σ with the product of completions above Σ. The per-place decomposition exists, so this is assembly.
- **Compactness of J(F) (§2.7).** This needs the compactified Picard space built from the Quot functor and the dualizing sheaf, and its rational-point comparison with J. Nothing of this is in the tree.
- **The rest of §1.15.** Define the partial Euler product L^S, the full and completed L-functions and convergence on Re s > 1 + w/2. All of these need the compatible-system carrier. Also reconcile the real-place multiplicities. In Lean, 2d± = n ± (−1)^{w/2+(n−1)/2}δ for odd n, but the README displays (−1)^{w/2}. The two differ when n ≡ 3 mod 4.
- **Torsor form of §2.5a.** Extend the module density to torsors under finite projective modules. This needs vanishing of the first quasi-coherent cohomology on affine schemes (SchemeAndStackFoundations §2.6).
- **Function-field Chebotarev and Frobenius generators (§§2.11–2.12).** The roadmap proves these by twisting and the Lang–Weil estimate. No Lang–Weil estimate turns up in the tree.
