<!--tauceti-status:v1 {"roadmap":"FlagVarieties","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the orbit-to-quotient isomorphism X = G/Stab(x) for homogeneous varieties with smooth stabilizer (0.3)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"standard parabolics P_J and their order classification; blocked on ReductiveGroups 7/7b","state":"untouched"},{"id":"Layer 3","remaining":"general G: conjugacy to a unique P_J; needs Layer 2 and N_G(B)(k) = B(k). Done for GL(n+1)","state":"partial"},{"id":"Layer 4","remaining":"completeness of G/B for 4.1 and the full equivalence, and classification of projective homogeneous G-varieties (4.3)","state":"partial"},{"id":"Layer 5","remaining":"5.2 for general G: needs N_G(B)(k) = B(k) and Layer 2's P_J to state it as J ⊆ K; done for GL(n+1)","state":"partial"},{"id":"Layer 6","remaining":"torus, SL2, GL_n and GL3 model comparisons with incidence schemes","state":"untouched"}],"readme_sha":"84d8c73f38d03aa9fff513b9b8ec1aea809fe13577feaa4d2c22db7b1bf5e5fe","roadmap":"FlagVarieties","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: FlagVarieties

This file documents the status of the FlagVarieties roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The general-linear case is done for headlines 1, 2 and 5. For a general group, "proper implies parabolic" (§4.2) and the base-point description of equivariant morphisms (§5.1) are proved. For a general group, headline 5 and the uniqueness step of headline 2 are proved for overgroups of B only, under the hypothesis that B is self-normalizing. The standard parabolics P_J (Layer 2), completeness of G/B, the orbit-to-quotient comparison and the classification of projective homogeneous varieties have not begun, and most of them wait on ReductiveGroups.

### Named results

- **Proper implies parabolic** — over an algebraically closed field, a smooth closed subgroup H of a reduced finite-type affine group is parabolic once a projective orbit scheme representing G/H is proper. In characteristic zero, smoothness is not needed ([`isParabolicOverAlgClosed_of_isProper_projectiveOrbitToSpec`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Parabolic/ProjectiveOrbit.html#TauCeti.HopfIdeal.isParabolicOverAlgClosed_of_isProper_projectiveOrbitToSpec)).
- **Equivariant morphisms come from fixed points** — evaluation at eP identifies the equivariant morphisms G/P → G/Q of representing schemes with the P-fixed points of G/Q. Over an algebraically closed field, these morphisms are exactly the maps xP ↦ xgQ with g⁻¹Pg ⊆ Q ([`isModHom_iff_exists_eq_representedQuotientRightMul`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Fppf/Quotient/Homogeneous/Scheme/Equivariant.html#CommHopfAlgCat.isModHom_iff_exists_eq_representedQuotientRightMul)).
- **Equivariant morphisms are projections** — suppose P and Q contain a Borel subgroup that equals its own normalizer on rational points. Then an equivariant morphism G/P → G/Q exists only when P ⊆ Q, and it is then the projection ([`isModHom_iff_exists_eq_fppfHomogeneousQuotientSchemeMap`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Fppf/Quotient/Homogeneous/Scheme/Borel.html#TauCeti.HopfIdeal.IsBorelOverAlgClosed.isModHom_iff_exists_eq_fppfHomogeneousQuotientSchemeMap)). For GLₙ₊₁ it is proved in terms of labels: the equivariant morphisms GL/P_J → GL/P_K are exactly the projections for J ⊆ K ([`isModHom_iff_exists_subset_eq_fppfHomogeneousQuotientSchemeMap_standardWeight`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Weight/Parabolic/Equivariant.html#TauCeti.GeneralLinear.isModHom_iff_exists_subset_eq_fppfHomogeneousQuotientSchemeMap_standardWeight)).
- **Parabolic types in GLₙ₊₁** — over an algebraically closed field, every parabolic subgroup of GLₙ₊₁ is conjugate to exactly one standard block parabolic P_J. Conjugacy classes of parabolics therefore correspond to the subsets J ([`parabolicConjugacyClassEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Weight/Parabolic/Conjugacy.html#TauCeti.GeneralLinear.parabolicConjugacyClassEquiv)).
- **Parabolics containing B in GLₙ₊₁** — a closed subgroup scheme of GLₙ₊₁ is reduced and contains the upper-triangular subgroup exactly when it is the weight parabolic of a decreasing integer weight. In characteristic zero, the reducedness hypothesis can be dropped ([`isReduced_and_le_upperTriangular_definingHopfIdeal_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Weight/Parabolic/Classification.html#TauCeti.GeneralLinear.isReduced_and_le_upperTriangular_definingHopfIdeal_iff)).

### Notable definitions and infrastructure

- **Universal property of a represented quotient** — morphisms out of a scheme representing G/N correspond to right N-invariant morphisms out of G (Milne 5.22). This is what lets sheaf-level constructions, such as the G-action and the maps xP ↦ xgQ, descend to schemes ([`representedQuotientHomEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Fppf/Quotient/Homogeneous/Scheme.html#CommHopfAlgCat.representedQuotientHomEquiv)).
- **Rational points of a homogeneous quotient** — over an algebraically closed field, (G/N)(k) = G(k)/N(k), compatibly with translation and the projections. This turns fixed-point and stabilizer arguments into statements about cosets ([`fppfHomogeneousQuotientRationalPointsEquiv`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Algebra/AlgebraicGroup/Fppf/Quotient/Homogeneous/RationalPoints.html#CommHopfAlgCat.fppfHomogeneousQuotientRationalPointsEquiv)).
- **Point detection of closed subgroups** — reduced finite-type closed subgroups embed, preserving order, into the subgroups of geometric points. This lets a classification of point groups be lifted back to subgroup schemes ([`quotientPointsOrderEmbedding`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Points/Embedding.html#TauCeti.HopfIdeal.quotientPointsOrderEmbedding)).

### Roadmap coverage

Layer 1 is done. Layer 0 is done except for the orbit-to-quotient isomorphism (0.3). Layers 3, 4 and 5 are partial:

- **Layer 3** is done for GLₙ₊₁. For a general group, the uniqueness bridge is proved: conjugate overgroups of a self-normalizing Borel are equal. It is not yet applied to standard parabolics P_J, and self-normalization is not yet proved.
- **Layer 4** has §4.2 (proper implies parabolic) and the §4.1 argument except for its input that G/B is complete. The full equivalence and §4.3 are not proved.
- **Layer 5** has §5.1 at the scheme level, and §5.2 for GLₙ₊₁ and for overgroups of a self-normalizing Borel.

Layers 2 and 6 are untouched.

## The frontier

- **Self-normalizing Borel, N_G(B)(k) = B(k)** — this is the only extra hypothesis in the general theorems on equivariant morphisms and conjugate overgroups. The README obtains it from `gap:tits-system-of-points` with `TitsSystem.normalizer_subgroupB`.
- **Borel containment implies proper (4.1)** — this is blocked only on completeness of G/B (`gap:complete-borel-quotient`). Once it is proved, it gives the converse of §4.2 and the full equivalence "parabolic ⇔ proper ⇔ projective".
- **Standard parabolics P_J (Layer 2, and Layers 3 and 5 in J-form)** — this is blocked on ReductiveGroups 7/7b, which must supply the scheme P_J with P_J(k) = B(k)W_J B(k) (`gap:standard-parabolic-scheme`). With P_J and self-normalization available, the existing overgroup theorems give headlines 2 and 5 in their stated form.
- **Orbit-to-quotient comparison (0.3) and projective homogeneous varieties (4.3)** — 0.3 needs ReductiveGroups 3A.1's scheme orbit maps and stabilizers. 4.3 also needs 4.1 and the general type classification.
- **Concrete checks (Layer 6)** — the abstract GLₙ₊₁ classifications are in place. What remains is the comparison of GL/P_J with SchubertGeometry's incidence schemes, together with the torus, SL₂ and GL₃ cases.
