<!--tauceti-status:v1 {"roadmap":"AutomorphicBundlesPartII","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Levi torsor and coefficients (§§1.1–1.3), C_can/C_sub with perfectness and base change (§1.4), finite étale trace (§1.5), Serre duality (§1.6)","state":"partial"},{"id":"Layer 2","remaining":"equivariant Čech model (§2.1), sheaf-level Galois projectivity (§2.2), finite perfect Aₙ[Δ]-models (§2.4), deck descent (§2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"cf0957691f9c86880387a1e8c62e41e46dfabbd9ebdcb4968836875e26236adb","roadmap":"AutomorphicBundlesPartII","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: AutomorphicBundlesPartII

This file documents the status of the AutomorphicBundlesPartII roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are partial. Layer 1 has its coefficient duality, coherent homology with its contragredient deck action, integer-degree cohomology and derived global sections, but finite-coefficient Serre duality, the Levi torsor and the integral complexes C_can and C_sub are not proved. Layer 2 has the affine group-algebra projectivity and freeness of torsor coefficient modules. Layers 3 to 8 have not begun.

### Named results

- **Matlis self-duality of O/(a)** — for a ≠ 0, O/(a) is isomorphic to its Matlis dual Hom_O(O/(a), K/O), with x sent to y ↦ yx/a mod O. This is the identification Aₙ ≃ (E/O)[ϖⁿ] that §§1.5–1.6 rely on, and it is compatible with reduction along the coefficient tower ([`quotientEquivMatlisDual`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/QuotientSelfDual.html#TauCeti.IsDiscreteValuationRing.quotientEquivMatlisDual)).
- **Coherent homology as a linear dual** — for a ≠ 0, H_i(Y, F ⊗ O/(a)) is the O/(a)-linear dual of the cohomology of the Serre-dual coefficient reduced modulo a, naturally in F. Over a PID that is not a field, the two have the same length ([`equivDual`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/CoherentHomology.html#AlgebraicGeometry.Scheme.Modules.CoherentHomology.equivDual)).
- **The contragredient deck action** — automorphisms of a cover Y → X act on coherent homology with ⟨δλ, x⟩ = ⟨λ, δ⁻¹x⟩, and evaluation is deck invariant, ⟨δλ, δx⟩ = ⟨λ, x⟩ ([`equivLinearMap_deckRepresentation_dualCoefficientDeckRepresentation`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/CoherentHomology/Deck.html#AlgebraicGeometry.Scheme.Modules.CoherentHomology.equivLinearMap_deckRepresentation_dualCoefficientDeckRepresentation)).
- **Group-algebra freeness of torsor coefficients** — for a finite étale torsor under a finite commutative p-group over an Artinian local base Λ in which p is not a unit, such as O/ϖⁿ, N ⊗_A B is free over Λ[G] whenever N is Λ-flat. Without the p-group hypothesis it is still projective ([`free_tensorProduct_monoidAlgebra_of_isPGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/MonoidAlgebra.html#TauCeti.Algebra.IsFiniteEtaleTorsor.free_tensorProduct_monoidAlgebra_of_isPGroup)).
- **Derived global sections compute sheaf cohomology** — for a sheaf of modules M on a scheme over R, the cohomology of RΓ(X, M[0]) is Hⁱ(X, M) in every integer degree, naturally in M, and vanishes in negative degrees ([`derivedGlobalSectionsHomologyIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/GlobalSections.html#AlgebraicGeometry.Scheme.Modules.derivedGlobalSectionsHomologyIso)).

### Notable definitions and infrastructure

- **Coherent homology and its pushforward.** [`CoherentHomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/CoherentHomology.html#AlgebraicGeometry.Scheme.Modules.CoherentHomology) is the Matlis dual of the cohomology of Hom(F, Ωᵈ) ⊗ O/(a). Its [pushforward](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/CoherentHomology/Pushforward.html#AlgebraicGeometry.Scheme.Modules.CoherentHomology.pushforward) along morphisms over Spec O is dual to pullback, so it is adjoint to pullback under evaluation. The deck action is built on it.
- **Cohomology in integer degrees.** [`integerCoherentCohomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Integer.html#AlgebraicGeometry.Scheme.Modules.integerCoherentCohomology) extends Hⁱ(X, F) by zero to negative degrees. It has a long exact sequence that is exact in every integer degree, which the duality headline's H^(d−i) needs.
- **Trace-one elements in finite étale torsors.** Every finite étale torsor [has an element of trace one](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Torsor/Basic.html#TauCeti.Algebra.IsFiniteEtaleTorsor.exists_sum_smul_eq_one), even when |G| is zero in the base. This gives group-algebra projectivity without averaging, as §2.2 demands.

### Roadmap coverage

Layer 1 is partial:

- **§§1.1–1.3** (Levi torsor, dual-Weyl coefficients, weight dictionary): nothing has landed.
- **§1.4:** integer-degree cohomology and native derived global sections exist. C_can and C_sub, their perfectness over O and their base change to Aₙ do not.
- **§1.5:** coherent homology has its definition, its functoriality, the comparison with linear duals, the contragredient deck action and pushforward–pullback adjointness. A search of the index finds no finite étale trace on cohomology.
- **§1.6:** Serre duality with finite coefficients is stated in `Suggested.lean` and not proved.

Layer 2 is partial:

- **§§2.2–2.3:** the affine group-algebra projectivity, flatness and freeness have landed. Freeness is stated directly over an Artinian base, not as a reduction of O-flat data.
- **§2.1, §§2.4–2.5:** the sheaf-level form, the equivariant Čech model, finite perfect Aₙ[Δ]-models and deck descent are absent.

Layers 3 through 8 are untouched.

## The frontier

- **Étale trace on coherent cohomology (§1.5).** A trace Hⁱ(Y, f*G) → Hⁱ(X, G) for finite étale f, and its adjointness with pullback under evaluation, would finish §1.5.
- **Finite-coefficient Serre duality (§1.6).** The integer-degree cohomology it is stated against exists, but the theorem is unproved. It needs f^!Aₙ = ω[d] and proper coherent duality. `Suggested.lean` notes that its trace naturality needs the coherent duality trace.
- **Integral coherent complexes (§1.4).** RΓ now exists, so what remains is to apply it to F_can and F_sub, then prove perfectness over O and base change to Aₙ via EnhancedDerivedSheaves E1.9, and build the boundary triangle. The extensions themselves need the integral automorphic coefficients of §1.2.
- **Equivariant Čech and perfect models (§§2.1, 2.4–2.5).** The affine freeness is ready to feed the Čech terms. Still to come are the Δ-equivariant Čech complex on a scheme cover, finite perfect Aₙ[Δ]-models and derived deck descent.
- **The integral Levi torsor and its coefficients (§§1.1–1.3).** Nothing has landed. These need the deep-level toroidal models of ShimuraCompactifications 7.19–7.31 and the integral dual-Weyl lattices of ReductiveGroups §10B.
