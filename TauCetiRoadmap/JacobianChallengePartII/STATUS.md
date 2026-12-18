<!--tauceti-status:v1 {"roadmap":"JacobianChallengePartII","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 for non-Noetherian test schemes; representability with open and closed degree pieces and sheaf-section degree (§0.3); the torsors over it (§0.4)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"Abel map into Pic1 without an assumed Picard scheme, section-free degree-d Abel-Jacobi maps, closed immersion, finiteness, curve difference j","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"canonical Abel map i_omega, specialization of the group-object maps to J, finiteness of the tail isogeny, properness of Faltings-Zhang","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"9b4f450909a3db147518aa7f6c04ab5b56f4cb2482ce7b61fffd4e860bdd82f3","roadmap":"JacobianChallengePartII","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: JacobianChallengePartII

This file documents the status of the JacobianChallengePartII roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Finite-stage descent (§0.0) is now complete, and fibre degree is locally constant over locally Noetherian test schemes. Layer 0's sheaf-level degree components and the group-object algebra behind Layer 5 were already in place. All of it still waits on representability of the relative Picard sheaf, which has not landed. No relative Jacobian, polarization or theta identity exists yet.

### Named results

- **Local constancy of fibre degree** — for a proper smooth family of curves and a locally Noetherian test scheme T, every class in Pic(X_T)/Pic(T) has a locally constant degree function on T that gives its degree at every field-valued point ([`exists_locallyConstant_relativePicardFiberDegree_of_isLocallyNoetherian`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/PicZero/LocallyConstant.html#TauCeti.AlgebraicGeometry.exists_locallyConstant_relativePicardFiberDegree_of_isLocallyNoetherian)). It rests on Euler-characteristic degree being locally constant over a Noetherian ring ([`isLocallyConstant_eulerDegree_fiber`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Degree/LocallyConstant.html#TauCeti.AlgebraicGeometry.LineBundleClass.isLocallyConstant_eulerDegree_fiber)).
- **Line bundles on a limit come from a finite stage** — along a cofiltered limit of qcqs schemes with affine transitions, every invertible sheaf is pulled back from some stage ([`exists_pullback_obj_iso_of_invertibleSheaf`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Limit.html#CategoryTheory.Limits.IsLimit.exists_pullback_obj_iso_of_invertibleSheaf)). Morphisms between such bundles, and finitely many equalities among them, descend too ([`exists_forall_pullback_map_eq_of_isLimit`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Limit.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.exists_forall_pullback_map_eq_of_isLimit)).
- **Degree components of the relative Picard sheaf** — for a smooth proper family with geometrically connected fibres, the degree-d sections form an fppf subsheaf Picᵈ_{X/S}. Degrees add, the components respect base change, and Pic⁰ is the existing degree-zero sheaf ([`isSheaf_relativePicardDegreeFppfSubfunctor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/DegreeComponent.html#TauCeti.AlgebraicGeometry.isSheaf_relativePicardDegreeFppfSubfunctor)).
- **The section-free Abel morphism** — a point x of the curve goes to the class of O(Γₓ), with no section of X → S ([`abelMorphism`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Abel/PicardScheme.html#TauCeti.AlgebraicGeometry.abelMorphism)). It assumes that a Picard scheme exists, and it targets the whole Picard scheme rather than Pic¹.
- **The shifted-power factorization** — for a group object with c(y)/c(x) = d(x, y)ᵉ, triangular coordinates turn the shifted power of c into the shifted Faltings–Zhang morphism followed by the e-th power on the tail ([`shiftedPower_comp_triangularIso_hom`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Grp/TailPower.html#TauCeti.GrpObj.shiftedPower_comp_triangularIso_hom)). This is the abstract core of §5.6.

### Notable definitions and infrastructure

- **Unit cocycles.** A [`UnitCocycle`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Cocycle.html#TauCeti.AlgebraicGeometry.UnitCocycle) on a covering family is a compatible system of unit transition functions. For an fpqc cover, such a cocycle twists the trivial descent datum into that of a line bundle ([`exists_isInvertible_iso_twist`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Cocycle.html#TauCeti.AlgebraicGeometry.UnitCocycle.exists_isInvertible_iso_twist)). This gives a general way to build bundles by gluing.
- **Fibre degree of a sheaf section.** [`relativePicardFppfSheafFiberDegree`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/DegreeComponent.html#TauCeti.AlgebraicGeometry.relativePicardFppfSheafFiberDegree) reads off a degree at each geometric point for sections of the sheafification. These sections need not come from actual line bundles. The new local constancy is proved for actual classes, not yet for these sheaf sections.
- **The Faltings–Zhang morphism of a group object.** [`faltingsZhang`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Grp/FaltingsZhang.html#TauCeti.GrpObj.faltingsZhang) sends (x₀, …, x_m) to (d(x₀, x₁), …, d(x₀, x_m)). It and its shifted variant commute with monoidal functors, so once the Jacobian exists, Layer 5 becomes a specialization.

### Roadmap coverage

Layer 0 is partial:
- §0.0 and §0.2 are done.
- §0.1 holds for locally Noetherian test schemes but not yet for arbitrary ones.
- §0.4 has its action and difference, but only on components assumed to be represented.
- §0.3 (representability, with the locally constant degree on sheaf sections and open and closed degree pieces) is open.

Layer 2 is partial. §2.1's Abel map exists, conditional on a Picard scheme and not yet into Pic¹. Pointed Abel–Jacobi maps of degree d exist when a section is given. The section-free §§2.2–2.7 are open, apart from an abstract group-object difference.

Layer 5 is partial. §5.5 is done, and §§5.2–5.4 and §5.6 exist for a general group object. i_ω (§5.1) and the specialization to the Jacobian are missing.

Layers 1, 3, 4, 6 and 7 are untouched: a search finds no relative Jacobian, polarization, theta or Poincaré bundle, Hodge bundle or level structure.

## The frontier

- **§0.1 for arbitrary test schemes.** Descend a class to a finite-type stage with [`exists_pullback_obj_iso_of_invertibleSheaf`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Limit.html#CategoryTheory.Limits.IsLimit.exists_pullback_obj_iso_of_invertibleSheaf), apply the Noetherian theorem there, and glue. Both ingredients are now in place.
- **Representability (§0.3).** A Picard scheme has to be produced, along with the locally constant degree of sheaf sections and the open and closed pieces Picᵈ. The Abel morphism and the torsor structure both assume it.
- **The relative Jacobian (§§1.1–1.3).** Pic⁰ has to be shown proper and to be an abelian scheme of relative dimension g, compatible with base change. This needs §0.3.
- **Abel–Jacobi maps and the curve difference (§§2.2–2.6).** Once the Abel morphism is shown to land in Pic¹, the torsor difference gives i_α and j(x, y) = [y] − [x]. The closed-immersion and finiteness theorems remain.
- **Layer 5 on the Jacobian.** This needs i_ω and then the factorization with e = 2g − 2. Finiteness of the tail isogeny reduces to [e] on J by [`morphismProperty_tailZPow_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Grp/TailPower.html#TauCeti.GrpObj.morphismProperty_tailZPow_iff).
