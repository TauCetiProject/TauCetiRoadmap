<!--tauceti-status:v1 {"roadmap":"StableReduction","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the has-genus-g predicate and its equivalent forms, ω for nodal families and its component degrees, global generation of powers of ω, H-projective morphisms","state":"partial"},{"id":"Layer 3","remaining":"stability criteria through ω, openness, automorphism finiteness for nodal and pointed curves, scheme clutching, single-marking contraction","state":"partial"},{"id":"Layer 4","remaining":"termination of normalized blowups in a regular model, contraction without an assumed ample line bundle","state":"partial"},{"id":"Layer 5","remaining":"existence of regular proper and minimal models, uniqueness of minimal models, adjunction on components over R and the genus formula","state":"partial"},{"id":"Layer 6","remaining":"torsion bound for the reduced special fibre, the nodal numerical conclusion; full ℓ-torsion outside subfields of ℂ needs deg [ℓ] = ℓ^{2g}","state":"partial"},{"id":"Layer 7","remaining":"genus one, genus at least two with the uniform bound, the simultaneous form","state":"partial"},{"id":"Layer 8","remaining":"the canonical contraction over a field, stabilization of prestable families via auxiliary sections, its uniqueness and descent, stable reduction","state":"untouched"},{"id":"Layer 9","remaining":"smooth closures of markings on non-regular models, marked stabilization, stable pointed reduction and uniqueness","state":"partial"},{"id":"Layer 10","remaining":"openness of stability for projective targets, the automorphism and ampleness characterizations","state":"partial"},{"id":"Layer 11","remaining":"map-level additivity and local constancy of degree, single-marking contraction, gluing of stable maps, map-aware stabilization","state":"partial"}],"readme_sha":"c1ee5905f243e17639b1d391c6950c56149a3a92bb3437e164cf4ef3ab4ad5d1","roadmap":"StableReduction","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: StableReduction

This file documents the status of the StableReduction roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 1 are done. Layer 2 now has genus in families, the degree criterion for ampleness on curves, openness of ampleness and polarised descent. Models over a DVR have intersection theory and common resolution. Regular and minimal models have not been constructed, nodal reduction is proved only in genus zero, and Layer 8 has not begun.

### Named results

- **The degree criterion for ampleness on curves.** On a proper scheme of dimension at most one over a field, a line bundle is ample exactly when it has positive degree on every integral closed curve. In families, relative ampleness is positivity on the geometric components of the fibres ([`isAmple_iff_intersectionNumber_pos_of_topologicalKrullDim_le_one`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Degree/Components.html#TauCeti.AlgebraicGeometry.LineBundleClass.isAmple_iff_intersectionNumber_pos_of_topologicalKrullDim_le_one), [`isRelativelyAmple_iff_forall_irreducibleComponents_intersectionNumber_pos`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Degree/GeometricComponents.html#TauCeti.AlgebraicGeometry.LineBundleClass.isRelativelyAmple_iff_forall_irreducibleComponents_intersectionNumber_pos)).
- **Local constancy of the genus in families.** For a proper flat family of curves over a locally Noetherian base, R¹f_*𝒪 is finite locally free, commutes with base change, and has rank the fibre genus when h⁰(𝒪) = 1 ([`rank_higherDirectImage_one_trivial`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Proper/StructureSheaf.html#AlgebraicGeometry.Scheme.Hom.rank_higherDirectImage_one_trivial)).
- **Openness of ampleness.** On a proper, finitely presented family, the fibres on which a line-bundle class is ample lie over an open set of the base. The class is relatively ample over exactly that set ([`isOpen_setOf_isAmple_pullback_fiberι`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple/AmpleLocus.html#TauCeti.AlgebraicGeometry.LineBundleClass.isOpen_setOf_isAmple_pullback_fiberι)).
- **Common resolution of models.** Let one proper model of a smooth curve over a DVR have a regular integral total space. It and any other proper model have a common regular resolution ([`exists_isProper_isRegular_nonempty_hom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/StableReduction/Model/CommonResolution.html#TauCeti.Model.exists_isProper_isRegular_nonempty_hom)).
- **The prime-torsion bound for numerical types.** For every prime ℓ > 768g − 768, a numerical type of genus g ≥ 2 has dim Pic(T)[ℓ] ≤ g ([`finrank_torsion_le_arithmeticGenus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/StableReduction/Picard/Torsion/Genus/Basic.html#TauCeti.NumericalType.finrank_torsion_le_arithmeticGenus)).

### Notable definitions and infrastructure

- **Polarised descent** ([`exists_baseChange_hom_isIso_and_isRelativelyAmple_invertibleSheaf_of_isRelativelyAmple`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/Polarised.html#TauCeti.DescentDatum.exists_baseChange_hom_isIso_and_isRelativelyAmple_invertibleSheaf_of_isRelativelyAmple)) descends a scheme with a relatively ample sheaf along fpqc covers. Morphisms, their polarisations and sections now descend too, so Layer 8's descent step has what it needs.
- **Sequences of normalized blowups** ([`IsNormalizedBlowupSequence`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/StableReduction/Model/NormalizedBlowup.html#TauCeti.Model.IsNormalizedBlowupSequence)) dominate every modification of a normal model. [Rational surface singularities](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/RationalSingularity/Basic.html#TauCeti.IsRationalSingularity) now exist for the Lipman-style argument.
- **The numerical type of a regular model** ([`specialFiberNumericalType`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/StableReduction/NumericalType/RegularModel.html#AlgebraicGeometry.Scheme.Hom.specialFiberNumericalType)) lets the torsion bound apply to actual models.

### Roadmap coverage

- **Done:** Layers 0 and 1, including [the dual-graph genus formula](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Node/DualGraph/Genus.html#AlgebraicGeometry.Scheme.genus_eq_arithmeticGenus_dualGraph).
- **Partial: the curve lane (Layers 2–3).**
  - Layer 2 lacks the "has genus g" predicate, ω for nodal families with its component degrees, global generation of powers of ω, and H-projective morphisms (§2.9).
  - Layer 3 has prestable, semistable and stable families, the structure-sheaf characterization, and the absence of vector fields in genus at least two for smooth function fields. It lacks the ω-characterizations of stability, openness, automorphism finiteness for nodal and pointed curves, scheme-level clutching and the single-marking contraction.
- **Partial: the model and Picard lanes (Layers 4–7).**
  - Layer 4 lacks termination of normalized blowups, and a Castelnuovo contraction that does not assume an ample bundle.
  - Layer 5 lacks regular proper and minimal models, uniqueness of minimal models, adjunction on components over R, and the genus formula.
  - Layer 6 lacks the bound for the reduced fibre and the nodal conclusion. Full ℓ-torsion is proved only over subfields of ℂ.
  - Layer 7 covers only genus zero.
- **Partial: Layers 9–11.** Markings extend only on regular models. Stable maps, their degrees and the first gluing lemmas exist, but openness, the §10.4 characterizations and map-aware stabilization do not.
- **Untouched: Layer 8.** No milestone is proved. Contraction and pinching lemmas for schemes are groundwork.

## The frontier

- **Regular proper models (Layers 4–5).** Normalized blowups still have to be shown to terminate in a regular model, which would give `exists_regular_proper_model`.
- **Contraction without an assumed ample bundle, then minimal models (Layers 4–5).** Castelnuovo contraction still assumes an ample line bundle on the total space. Either the bundle must be constructed or the hypothesis removed; iterated contraction and uniqueness come after that.
- **ω for nodal families (Layers 2–3).** Three things are still needed:
  - ω constructed beyond a chosen embedding
  - independence of the embedding
  - the component degrees deg ω|_E = 2g(Ẽ) − 2 + #branches

  With the degree criterion in place, those degrees would give the ampleness characterization of stability directly.
- **The reduced special fibre and the numerical conclusion (Layer 6).** Two pieces are open: Stacks 53.18.6's bound dim Pic(Y)[ℓ] ≤ h¹(𝒪_Y) + g_geom, and the multiplicity-one nodal conclusion. Outside subfields of ℂ, full ℓ-torsion still needs deg [ℓ] = ℓ^{2g}.
- **Nodal reduction in positive genus (Layer 7).** This waits on the items above and on adjunction over the DVR.
