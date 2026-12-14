<!--tauceti-status:v1 {"roadmap":"FlagVarieties","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the orbit-to-quotient isomorphism X = G/Stab(x) for homogeneous varieties with smooth stabilizer (0.3)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"standard parabolics P_J and their order classification; blocked on ReductiveGroups 7/7b","state":"untouched"},{"id":"Layer 3","remaining":"general G: conjugacy to a unique P_J; needs Layer 2 and N_G(B)(k) = B(k). Done for GL(n+1)","state":"partial"},{"id":"Layer 4","remaining":"completeness of G/B, which would make 4.1 and the full equivalence unconditional; classification of projective homogeneous G-varieties (4.3)","state":"partial"},{"id":"Layer 5","remaining":"5.2 for general G: needs N_G(B)(k) = B(k) and Layer 2's P_J to state it as J ⊆ K; done for GL(n+1)","state":"partial"},{"id":"Layer 6","remaining":"GL_n comparison with SchubertGeometry incidence schemes; torus and GL3 statements depending on 4.3","state":"partial"}],"readme_sha":"84d8c73f38d03aa9fff513b9b8ec1aea809fe13577feaa4d2c22db7b1bf5e5fe","roadmap":"FlagVarieties","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: FlagVarieties

This file documents the status of the FlagVarieties roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The general-linear case is done for headlines 1, 2 and 5, and SL₂ now has headline 3 in full. For a general group, "proper implies parabolic" is proved. Its converse is proved assuming that one G/B is complete, and the theorem on equivariant morphisms assumes that B is self-normalizing. The standard parabolics P_J (Layer 2), the orbit-to-quotient comparison and the classification of projective homogeneous varieties have not been proved, and most of them wait on ReductiveGroups.

### Named results

- **Proper implies parabolic** — over an algebraically closed field, a smooth closed subgroup H of a reduced finite-type affine group is parabolic once a projective orbit scheme representing G/H is proper ([`isParabolicOverAlgClosed_of_isProper_projectiveOrbitToSpec`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Parabolic/ProjectiveOrbit.html#TauCeti.HopfIdeal.isParabolicOverAlgClosed_of_isProper_projectiveOrbitToSpec)). The full equivalence follows once some G/B is complete ([`isProper_projectiveOrbitToSpec_iff_isParabolicOverAlgClosed`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Parabolic/ProjectiveOrbit.html#TauCeti.HopfIdeal.IsBorelOverAlgClosed.isProper_projectiveOrbitToSpec_iff_isParabolicOverAlgClosed)), and it holds unconditionally for groups with solvable rational points.
- **Proper is parabolic for SL₂** — a smooth closed subgroup of SL₂ has proper quotient exactly when it is SL₂ or a conjugate of B, and SL₂/B is the projective line ([`isProper_projectiveOrbitToSpec_iff_isParabolicOverAlgClosed`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SpecialLinear/Borel/ProjectiveLine.html#TauCeti.SpecialLinear.Borel.isProper_projectiveOrbitToSpec_iff_isParabolicOverAlgClosed)).
- **Equivariant morphisms are projections** — if P and Q contain a Borel subgroup that equals its own normalizer on rational points, an equivariant morphism G/P → G/Q exists only when P ⊆ Q, and it is then the projection ([`isModHom_iff_exists_eq_fppfHomogeneousQuotientSchemeMap`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Fppf/Quotient/Homogeneous/Scheme/Borel.html#TauCeti.HopfIdeal.IsBorelOverAlgClosed.isModHom_iff_exists_eq_fppfHomogeneousQuotientSchemeMap)). For GLₙ₊₁ this is proved unconditionally in terms of labels J ⊆ K ([`isModHom_iff_exists_subset_eq_fppfHomogeneousQuotientSchemeMap_standardWeight`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Weight/Parabolic/Equivariant.html#TauCeti.GeneralLinear.isModHom_iff_exists_subset_eq_fppfHomogeneousQuotientSchemeMap_standardWeight)).
- **Parabolic types in GLₙ₊₁** — every parabolic subgroup of GLₙ₊₁ is conjugate to exactly one standard block parabolic P_J ([`parabolicConjugacyClassEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Weight/Parabolic/Conjugacy.html#TauCeti.GeneralLinear.parabolicConjugacyClassEquiv)).
- **The two projective planes of GL₃** — the planes of lines and of planes in k³ are isomorphic varieties, but no GL₃-equivariant isomorphism exchanges them ([`nonempty_iso_and_not_exists_isModHom_iso_projectivePlanes`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Weight/Parabolic/Duality.html#TauCeti.GeneralLinear.nonempty_iso_and_not_exists_isModHom_iso_projectivePlanes)).

### Notable definitions and infrastructure

- **Universal property of a represented quotient** — morphisms out of a scheme representing G/N correspond to right N-invariant morphisms out of G (Milne 5.22). This is what lets sheaf-level constructions descend to schemes ([`representedQuotientHomEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Fppf/Quotient/Homogeneous/Scheme/Basic.html#CommHopfAlgCat.representedQuotientHomEquiv)).
- **Evaluation at the base point** — equivariant morphisms G/P → G/Q correspond to the P-fixed points of G/Q. This reduces the fifth headline to a fixed-point computation ([`representedQuotientEquivariantEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Fppf/Quotient/Homogeneous/Scheme/Equivariant.html#CommHopfAlgCat.representedQuotientEquivariantEquiv)).
- **Orbit maps of transitive actions** — for a transitive action on a reduced finite-type scheme, the orbit map is flat even for a nonreduced group, and it is smooth exactly when the stabilizer is. This is groundwork for the orbit-to-quotient comparison ([`smooth_orbitMap_iff_of_transitive`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupAction/Orbit/Transitive.html#TauCeti.SchemeAction.smooth_orbitMap_iff_of_transitive)).

### Roadmap coverage

Layer 1 is done. Layers 0, 3, 4, 5 and 6 are partial, and Layer 2 is untouched.

- **Layer 0** is done except for the orbit-to-quotient isomorphism (0.3). The orbit maps of transitive scheme actions are in place.
- **Layer 3** is done for GLₙ₊₁. Closed overgroups of the upper-triangular subgroup are self-normalizing in GLₙ₊₁ and SLₙ₊₁. For a general group, the uniqueness bridge is proved, but self-normalization of B is not.
- **Layer 4** has §4.2. It has §4.1 and the full equivalence assuming that one G/B is complete, and unconditionally for solvable groups and SL₂. §4.3 is not proved.
- **Layer 5** has §5.1, and §5.2 for GLₙ₊₁ and for overgroups of a self-normalizing Borel.
- **Layer 6** has SL₂ (SL₂/B ≅ ℙ¹, with its parabolics classified) and the GL₃ projective-plane example. For GLₙ₊₁ it has P_J as the stabilizer of its partial flag ([`weightParabolicDefiningHopfIdeal_standardWeight_eq_iSup_stabilizerHopfIdeal_flag`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Weight/Parabolic/Stabilizer.html#TauCeti.GeneralLinear.weightParabolicDefiningHopfIdeal_standardWeight_eq_iSup_stabilizerHopfIdeal_flag)). For a torus, the whole group is its only parabolic.

## The frontier

- **Completeness of G/B (4.1)** — this is now the only missing input for "proper ⇔ parabolic" for a general smooth connected group, because the conditional equivalence is already proved (`gap:complete-borel-quotient`).
- **Self-normalizing Borel, N_G(B)(k) = B(k)** — this is the only extra hypothesis in the general theorems on equivariant morphisms and conjugate overgroups. The README obtains it from `gap:tits-system-of-points` with `TitsSystem.normalizer_subgroupB`.
- **Standard parabolics P_J (Layer 2, and Layers 3 and 5 in J-form)** — this is blocked on ReductiveGroups 7/7b (`gap:standard-parabolic-scheme`). With P_J and self-normalization available, the existing overgroup theorems give headlines 2 and 5 in their stated form.
- **Orbit-to-quotient comparison (0.3), then 4.3** — flatness and smoothness of transitive orbit maps are proved. Still missing is the isomorphism of a homogeneous X with the represented quotient G/Stab(x). 4.3 also needs 4.1 and the general type classification.
- **Remaining concrete checks (Layer 6)** — the comparison of GL/P_J with SchubertGeometry's incidence schemes. Also missing are the torus and GL₃ statements that rest on 4.3, such as "the only projective homogeneous variety of a torus is a point".
