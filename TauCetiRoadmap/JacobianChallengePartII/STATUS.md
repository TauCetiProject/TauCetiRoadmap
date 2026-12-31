<!--tauceti-status:v1 {"roadmap":"JacobianChallengePartII","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"representability of the relative Picard sheaf by a scheme with quasi-projective degree pieces (§0.3); the torsors of §0.4 then become unconditional","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"unconditional a1 and j, base change of j, section-free i_alpha (§2.2), closed immersion (§2.4), finiteness for d != 0 (§2.5), §§2.7-2.8","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"canonical Abel map i_omega, specialization of the group-object maps to J, finiteness of the tail isogeny, properness of Faltings-Zhang","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"9b4f450909a3db147518aa7f6c04ab5b56f4cb2482ce7b61fffd4e860bdd82f3","roadmap":"JacobianChallengePartII","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: JacobianChallengePartII

This file documents the status of the JacobianChallengePartII roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except for representability. That means descent, local constancy of degree over every test scheme, the degree components and the degree of sheaf sections. The section-free Abel morphism into Pic¹ and the curve difference j of Layer 2 exist, and so does the group-object algebra of Layer 5, but all of them assume a Picard scheme, which has not been constructed. No relative Jacobian, polarization, theta bundle, Hodge bundle or level structure exists yet.

### Named results

- **The section-free curve difference** — j(x, y) = [y] − [x] is a morphism X ×_S X → Pic⁰ built without a section ([`curveDifference`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Abel/CurveDifference.html#TauCeti.AlgebraicGeometry.curveDifference)). It vanishes on the diagonal, is antisymmetric, satisfies the cocycle relation, and agrees with the pointed Abel–Jacobi difference when a section exists.
- **The degree exact sequence** — every section of the relative Picard fppf sheaf has a unique locally constant degree, and 0 → Pic⁰ → Pic → ℤ → 0 is short exact on the big fppf site ([`relativePicardFppfSheafDegree_shortExact`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Degree/Hom.html#TauCeti.AlgebraicGeometry.relativePicardFppfSheafDegree_shortExact)).
- **Local constancy of fibre degree** — over a locally Noetherian base, every class in Pic(X_T)/Pic(T) has a locally constant degree function on T, for every test scheme T, Noetherian or not ([`exists_locallyConstant_relativePicardFiberDegree`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Degree/LocallyConstant.html#TauCeti.AlgebraicGeometry.exists_locallyConstant_relativePicardFiberDegree)).
- **Line bundles on a limit come from a finite stage** — along a cofiltered limit of qcqs schemes with affine transitions, every invertible sheaf, and every finite diagram of them, descends to some stage ([`exists_pullback_diagram_iso_of_invertibleSheaf`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Diagram.html#CategoryTheory.Limits.IsLimit.exists_pullback_diagram_iso_of_invertibleSheaf)).
- **The shifted-power factorization** — for a group object with c(y)/c(x) = d(x, y)ᵉ, triangular coordinates factor the shifted power of c through the shifted Faltings–Zhang morphism and the e-th power on the tail ([`shiftedPower_comp_triangularIso_hom`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Grp/TailPower.html#TauCeti.GrpObj.shiftedPower_comp_triangularIso_hom)). This is the abstract core of §5.6.

### Notable definitions and infrastructure

- **The section-free Abel morphism into Pic¹.** [`abelMorphismToPicardComponent`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Abel/CurveDifference.html#TauCeti.AlgebraicGeometry.abelMorphismToPicardComponent) sends x to the class of O(Γₓ) in the degree-one component, and j is its torsor difference. It is the input for the maps i_α.
- **Degree components from a Picard scheme.** [`instHasPicardComponent`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Degree/Decomposition.html#TauCeti.AlgebraicGeometry.instHasPicardComponent) says that once a Picard scheme exists over a locally Noetherian base, every degree component Picᵈ is representable. The torsor action and difference of §0.4 are stated on these represented components. So a single representability theorem would make Layer 0 unconditional.
- **The Faltings–Zhang morphism of a group object.** [`faltingsZhang`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Grp/FaltingsZhang.html#TauCeti.GrpObj.faltingsZhang) and its shifted variant commute with monoidal functors. Once the Jacobian exists, Layer 5 reduces to specialization.

### Roadmap coverage

Layer 0 is partial:
- §§0.0–0.2 are done.
- §0.3 has the degree of sheaf sections and its exact sequence, and representable degree pieces given a Picard scheme. The representability theorem itself is open.
- §0.4 exists on the represented components.

Layer 2 is partial:
- §2.1 exists into Pic¹ and §2.6 exists without base change, both assuming a Picard scheme.
- With a section, the degree-d Abel–Jacobi morphisms are represented ([`abelJacobiMorphismOfDegree`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Abel/Represented.html#TauCeti.AlgebraicGeometry.abelJacobiMorphismOfDegree)), and the degree-one map is universally injective and finite when the representing scheme is separated ([`isFinite_abelJacobi`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PicardFunctor/Abel/Finite.html#TauCeti.AlgebraicGeometry.isFinite_abelJacobi)).
- A search finds no section-free i_α for an actual bundle α (§2.2), no closed-immersion theorem (§2.4), and nothing for §§2.7–2.8.

Layer 5 is partial. §5.5 is done, and §§5.2–5.4 and §5.6 hold for a general group object. The canonical Abel map i_ω (§5.1) and the specialization to J are missing.

Layers 1, 3, 4, 6 and 7 are untouched. A search finds no relative Jacobian abelian scheme, no polarization, no Jacobian Poincaré bundle or twice-theta, and no Hodge bundle or level structure for curve families.

## The frontier

- **Representability (§0.3).** Produce the Picard scheme over a projective curve family, with quasi-projective degree pieces. Everything conditional in Layers 0, 2 and 5 waits on it.
- **The relative Jacobian (§§1.1–1.3).** Pic⁰ has to be shown proper and an abelian scheme of relative dimension g, compatible with base change. This needs §0.3.
- **Degree-d maps and the Abel immersion (§§2.2, 2.4, 2.5).** Build i_α from a₁ and an actual degree-d bundle α. Prove the pointed degree-one map unramified to get a closed immersion, then descend from covers on which a section exists. Universal injectivity and finiteness are already in place for the pointed map.
- **Base change of j and §2.7.** Check that the curve difference commutes with base change, then identify it with the Abel map of the diagonal over the first factor. §2.7 also needs §1.3.
- **Layer 5 on the Jacobian.** This needs i_ω and then the factorization with e = 2g − 2. Finiteness of the tail isogeny reduces to [e] on J by [`morphismProperty_tailZPow_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Grp/TailPower.html#TauCeti.GrpObj.morphismProperty_tailZPow_iff).
