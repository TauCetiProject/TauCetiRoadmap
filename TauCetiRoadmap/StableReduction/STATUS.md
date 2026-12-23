<!--tauceti-status:v1 {"roadmap":"StableReduction","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"genus in families, dualizing sheaf and its component degrees, global generation of ω powers, openness of ampleness, polarized étale descent","state":"partial"},{"id":"Layer 3","remaining":"stability criteria through ω, openness, automorphism finiteness, scheme clutching, single-marking contraction","state":"partial"},{"id":"Layer 4","remaining":"termination of normalized blowups, contraction without an assumed ample line bundle","state":"partial"},{"id":"Layer 5","remaining":"existence of regular proper and minimal models, uniqueness of minimal models, adjunction through ω and the genus formula","state":"partial"},{"id":"Layer 6","remaining":"torsion bound for the reduced special fibre, the nodal numerical conclusion; full ℓ-torsion still assumes Pic⁰ represented with rank ℓ^{2g}","state":"partial"},{"id":"Layer 7","remaining":"genus one, genus at least two with the uniform bound, the simultaneous form","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"smooth closures of markings on non-regular models, marked stabilization, stable pointed reduction and uniqueness","state":"partial"},{"id":"Layer 10","remaining":"openness of stability for projective targets, the automorphism and ampleness characterizations","state":"partial"},{"id":"Layer 11","remaining":"map-level additivity and local constancy of degree, single-marking contraction, gluing of stable maps, map-aware stabilization","state":"partial"}],"readme_sha":"1eb6a4ed3143f372919fcd5b6a875a458eb8d2fb03044708e70914b106c706a8","roadmap":"StableReduction","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: StableReduction

This file documents the status of the StableReduction roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 1 are complete, and Layer 1 ends with the genus formula pₐ = Σ g_v + b₁. On regular models, intersection theory, common resolution and Castelnuovo's contraction are in place, but the contraction assumes an ample line bundle. Regular and minimal models have not been constructed, and neither have the dualizing sheaf or genus in families. Nodal reduction is proved only in genus zero, and Layer 8 has not begun.

### Named results

- **The genus formula.** For a prestable curve over an algebraically closed field, the arithmetic genus equals the genus Σ g_v + b₁ of its dual graph ([`genus_eq_arithmeticGenus_dualGraph`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Node/DualGraph/Genus.html#AlgebraicGeometry.Scheme.genus_eq_arithmeticGenus_dualGraph)).
- **Common resolution of models.** A proper model of a smooth curve over a DVR with regular integral total space, and any other proper model of the same curve, have a common regular resolution. ([`exists_isProper_isRegular_nonempty_hom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/StableReduction/Model/CommonResolution.html#TauCeti.Model.exists_isProper_isRegular_nonempty_hom)).
- **Castelnuovo's contraction of models.** In the special fibre of an integral regular proper model, an exceptional curve of the first kind contracts to a morphism of models, provided the total space carries an ample line bundle ([`exists_hom_isContraction_of_isExceptionalCurveOfFirstKind`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/StableReduction/Model/Contraction.html#TauCeti.Model.exists_hom_isContraction_of_isExceptionalCurveOfFirstKind)).
- **The kernel of the intersection matrix.** On a regular model with connected special fibre, the vertical pairing is negative semidefinite with kernel spanned by the multiplicities, as in Stacks 55.9.7 ([`ker_mulVecLin_specialFiberIntersectionMatrix`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IntersectionNumber/Matrix.html#AlgebraicGeometry.Scheme.Hom.ker_mulVecLin_specialFiberIntersectionMatrix)).
- **The prime-torsion bound for numerical types.** For every prime ℓ > 768g − 768, a numerical type of genus g ≥ 2 has dim Pic(T)[ℓ] ≤ g ([`finrank_torsion_le_arithmeticGenus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/StableReduction/Picard/Torsion/Genus/Basic.html#TauCeti.NumericalType.finrank_torsion_le_arithmeticGenus)).

### Notable definitions and infrastructure

- **The numerical type of a regular model** ([`specialFiberNumericalType`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/StableReduction/NumericalType/RegularModel.html#AlgebraicGeometry.Scheme.Hom.specialFiberNumericalType)) records the multiplicities, the intersection matrix and the component genera. It carries the torsion bound to actual models.
- **Models from modifications** ([`Model.ofModification`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/StableReduction/Model/Modification.html#TauCeti.Model.ofModification)). A modification of a normal model is an isomorphism over the generic fibre, so it is again a model.
- **Stable families** ([`StableFamily`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Stability.html#TauCeti.AlgebraicGeometry.StableFamily)) are prestable families whose geometric fibres have genus at least two and no rational tails or bridges. They are the target notion for Layers 8–9.

### Roadmap coverage

- **Done:** Layers 0 and 1.
- **Partial, the curve lane (Layers 2 and 3).**
  - Layer 2 has Grauert's theorem, relative ampleness, additivity of degree and relative linear systems, and now [projectivity as properness plus a relatively ample bundle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/ProjectiveMap/RelativelyAmple.html#TauCeti.AlgebraicGeometry.isProjective_iff_isProper_and_exists_isRelativelyAmple). It lacks genus in families, the dualizing sheaf, openness of ampleness and polarized descent.
  - Layer 3 has stable and prestable families. It lacks the characterizations through ω, openness, finiteness of automorphisms, scheme-level clutching and the single-marking contraction.
- **Partial, the model and Picard lanes (Layers 4–7).**
  - Layer 4 has blowups, principalization, the intersection matrix of point blowups (including the README's C + E + 2F check), common resolution and the conditional contraction. Termination of normalized blowups is missing.
  - Layer 5 has relative minimality, [ℙ¹_R as a minimal model](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/StableReduction/Model/Minimal/Irreducible.html#TauCeti.Model.isRelativelyMinimal_projectiveLine) and the relations Σⱼ (Cᵢ·Cⱼ) mⱼ = 0. It does not have existence of regular proper or minimal models, uniqueness, adjunction, or the genus formula of Stacks 55.11.2.
  - Layer 6 has the numerical torsion bound and [finite étale torsion of Pic⁰](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/PicZero/Torsion.html#AlgebraicGeometry.Scheme.etale_torsion_picardComponent_zero), assuming Pic⁰ is represented. It lacks the reduced-fibre bound and the nodal conclusion.
  - Layer 7 covers genus zero only.
- **Partial, Layers 9–11.** Markings extend only on regular models. Stable maps and their degrees exist, but openness, the §10.4 characterizations and map-aware stabilization do not.
- **Untouched:** Layer 8.

## The frontier

- **Regular proper models (Layers 4–5).** Normalized blowups have finitely many non-regular points. What remains is to show the process terminates, and then to construct `exists_regular_proper_model`.
- **Contraction without an assumed ample bundle, then minimal models (Layers 4–5).** Projective now means proper with a relatively ample bundle. One still has to supply that bundle for the regular proper models that arise, or remove the hypothesis. After that come iterated contraction to a minimal model and its uniqueness in positive genus.
- **The reduced special fibre and the numerical conclusion (Layer 6).** The bound dim Pic(Y)[ℓ] ≤ h¹(𝒪_Y) + g_geom of Stacks 53.18.6 is still to be proved, and so is the multiplicity-one nodal conclusion. Full ℓ-torsion still takes representability of Pic⁰ and its rank ℓ^{2g} as inputs.
- **The dualizing sheaf and stability through ω (Layers 2–3).** Construct ω_{X/S} for nodal families and compute its component degrees. Together with openness of ampleness, this gives the ω-characterizations of stability.
- **Nodal reduction in positive genus (Layer 7).** This waits on the items above and on adjunction.
