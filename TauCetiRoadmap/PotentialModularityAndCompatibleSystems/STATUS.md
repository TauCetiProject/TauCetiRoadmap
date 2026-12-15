<!--tauceti-status:v1 {"roadmap":"PotentialModularityAndCompatibleSystems","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.15 L-functions beyond the archimedean factors, and §§1.1–1.14, 1.16–1.22; all need the shared compatible-system carrier","state":"partial"},{"id":"Layer 2","remaining":"torsor form of 2.5a, the rest of 2.7, Skolem data, rigidified Picard sheaves, the curve integral-point theorem, 2.9–2.13 and 2.15–2.23","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"ecdb5e6e750b855bb6d42a4d7dc3c3c59ae8118dedf4cea9726ddcab9c6d8387","roadmap":"PotentialModularityAndCompatibleSystems","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: PotentialModularityAndCompatibleSystems

This file documents the status of the PotentialModularityAndCompatibleSystems roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have begun. Layer 2 has the approximation inputs to Moret–Bailly's theorem and linear disjointness through towers. Layer 1 has the archimedean Gamma factors and root numbers of §1.15. No layer is complete, and Layers 3–13 are untouched.

### Named results

- **Additive strong approximation away from one place.** For a number field K and any place w, finite or infinite, some element of K lies in prescribed nonempty local opens at finitely many places and is integral at every other finite place except w ([`exists_forall_algebraMap_mem_and_forall_norm_le_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Approximation/Strong.html#TauCeti.GlobalNumberFields.exists_forall_algebraMap_mem_and_forall_norm_le_one)).
- **Strong approximation for finite modules.** A finite module over the S-integers is dense in the product of its scalar extensions to the completions away from w ([`denseRange_one_tmul_integer_pi`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Approximation/Strong.html#TauCeti.GlobalNumberFields.denseRange_one_tmul_integer_pi)). The same holds over a holomorphy ring of a function field ([`denseRange_one_tmul_holomorphyRing_pi`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Consequences/StrongApproximation.html#TauCeti.Place.denseRange_one_tmul_holomorphyRing_pi)).
- **Compactness of the unit quotient.** Over a finite constant field, the product of the local unit groups at a finite set T is compact modulo the units of 𝒪_S, whenever some place lies in neither S nor T ([`compactSpace_quotient_range_holomorphyRingUnitsToPiCompletion`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/HolomorphyRing/CompactUnitQuotient.html#TauCeti.compactSpace_quotient_range_holomorphyRingUnitsToPiCompletion)).
- **The archimedean factor of pure Hodge data.** For weight-w Hodge multisets over a number field, ∏_{v|∞} L_v(s) does not depend on the embedding chosen at each place and has no zeros on Re s > w/2. Where Γ_ℂ(s − w/2) ≠ 0 it agrees with BLGGT's quotient formula ([`archimedeanGammaFactor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/GammaFactor/Hodge.html#TauCeti.LFunctions.archimedeanGammaFactor)). The root number comes with it ([`archimedeanRootNumber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/GammaFactor/Hodge.html#TauCeti.LFunctions.archimedeanRootNumber)).
- **Linear disjointness through a tower.** Take C ⊆ B ⊆ A, with A and D linearly disjoint over C. Then A and BD are linearly disjoint over B ([`extendScalars_adjoin`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/LinearDisjoint.html#IntermediateField.LinearDisjoint.extendScalars_adjoin)), and A ∩ BD = B ([`inf_sup_eq_of_le`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IntermediateField/LinearDisjoint.html#IntermediateField.LinearDisjoint.inf_sup_eq_of_le)).

### Notable definitions and infrastructure

- **Density under base change.** If R is dense in a product of topological R-algebras, then a finite R-module is dense in the product of its scalar extensions ([`DenseRange.pi_one_tmul`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Module/DenseBaseChange.html#DenseRange.pi_one_tmul)). This turns strong approximation for rings into the module form in both settings.
- **Split Frobenius-generating primes force disjointness.** An extension that is completely split at primes whose Frobenius elements generate Gal(D/K) is linearly disjoint from D ([`linearDisjoint_of_closure_isArithFrobAt_eq_top`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SplitsCompletely/LinearDisjoint.html#IntermediateField.linearDisjoint_of_closure_isArithFrobAt_eq_top)). This is the field-theoretic comparison in §2.13.
- **The diagonal unit map** from the units of 𝒪_S to the product of the local unit groups over T ([`holomorphyRingUnitsToPiCompletion`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/HolomorphyRing/CompactUnitQuotient.html#TauCeti.holomorphyRingUnitsToPiCompletion)). It is what the boundary-algebra quotients of §2.7 will need.

### Roadmap coverage

Layer 1 is partial, and only in §1.15. The archimedean L-factors, the root numbers and the real-place multiplicities are done, as functions of Hodge data. The partial, full and completed L-functions and their convergence are not done, and neither is any of §§1.1–1.14 or §§1.16–1.22. These need the shared compatible-system carrier, which the tree does not contain.

Layer 2 is partial:
- §2.5a is done except for the torsor form.
- §2.7 has the compact unit quotient over a geometric base, but neither the boundary-algebra quotient nor the compactness of the generalized Jacobian.
- §2.14 is done, and §2.13's comparison lemma is present without the supplier theorem it compares.
- §§2.1–2.6, §2.8 and the other field-selection refinements have not started.

Layers 3–13 are untouched: auxiliary moduli, both potential-modularity theorems, ring finiteness, prescribed lifts and the families built from them.

## The frontier

- **The rest of §1.15.** Define the partial Euler product L^S, the full and completed L-functions and convergence on Re s > 1 + w/2. All of these need the compatible-system carrier. Also reconcile the real-place multiplicities. The Lean d± carry a sign (−1)^{w/2+(n−1)/2}, where the README displays (−1)^{w/2}. The two agree in rank one but differ when n ≡ 3 mod 4.
- **Torsor form of §2.5a.** Extend the module density to torsors under finite projective modules. This needs vanishing of the first quasi-coherent cohomology on affine schemes (SchemeAndStackFoundations §2.6).
- **The rest of §2.7.**
  - The boundary-algebra unit quotient, which applies the proved compactness to the finite normalizations.
  - Compactness of J(F), which needs a compactified Picard space built from the Quot functor and the dualizing sheaf.
- **Function-field Chebotarev and Frobenius generators (§§2.11–2.12).** The roadmap proves these by twisting and the Lang–Weil estimate. No Lang–Weil estimate turns up in the tree.
- **Skolem data, local density and rigidified Picard sheaves (§§2.1–2.2, 2.5–2.6).** These are blocked on the topology on points of schemes over topological rings (ReductiveGroupsPartII RG2.0.1). They also need the relative rigidified Picard sheaf, which the existing objectwise rigidified line-bundle classes do not supply.
