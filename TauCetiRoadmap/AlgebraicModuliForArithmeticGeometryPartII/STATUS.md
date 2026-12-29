<!--tauceti-status:v1 {"roadmap":"AlgebraicModuliForArithmeticGeometryPartII","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"geometric index d_C (§0.2), closed-point testing (§0.5), Cartier-divisor normalization form","state":"partial"},{"id":"Layer 1","remaining":"numerical Néron–Severi and finite rank (§§1.2–1.3), closed-point nef test, bigness, Nakai–Moishezon and Kleiman criteria","state":"partial"},{"id":"Layer 2","remaining":"Picard scheme representability for proper schemes over a field, then the numerical local system","state":"untouched"},{"id":"Layer 3","remaining":"geometric connectedness of contraction fibres, ℚ-Cartier semiampleness, projective contractions and descent (§§3.4–3.8)","state":"partial"},{"id":"Layer 4","remaining":"labelled graphs, contractions of smooth surfaces, global Zariski lemma, descent of negative curves and fibre graphs","state":"partial"},{"id":"Layer 5","remaining":"ℚ-Cartier form of §5.6; special-fibre restriction over a DVR (§5.1) and §§5.2–5.5, 5.7–5.9","state":"partial"}],"readme_sha":"0d639bcda2cb10773106158085a39689d54fd99239230775b51ddd79774c17ae","roadmap":"AlgebraicModuliForArithmeticGeometryPartII","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: AlgebraicModuliForArithmeticGeometryPartII

This file documents the status of the AlgebraicModuliForArithmeticGeometryPartII roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the numerical groundwork of Layers 0 and 1 is in place, including base-field invariance, the cone of curves and the nef cone. On the contraction side there are rigidity, relative semiampleness and the §5.6 descent lemma. None of the main finiteness or criterion theorems has landed: numerical Néron–Severi, Nakai–Moishezon, Kleiman, and Schröer's descent theorems are all still open. Layer 2 has not begun.

### Named results

- **Descent of relatively semiample, numerically trivial classes** — Along a contraction onto a Noetherian scheme, a line-bundle class is relatively semiample and relatively numerically trivial [exactly when a positive power is pulled back from the target](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Semiample/Descent.html#TauCeti.AlgebraicGeometry.LineBundleClass.isRelativelySemiample_and_relNumericallyTrivial_iff). This is §5.6 for line bundles.
- **Rigidity of contractions** — Over a base S, a morphism that collapses the curves in the fibres of a contraction [factors uniquely through it](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigidity/Contraction.html#AlgebraicGeometry.Scheme.Hom.existsUnique_comp_eq_of_isContraction).
- **Base-field invariance of numerical triviality** — On every proper scheme over a field, [numerical triviality](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IntersectionNumber/Nef/BaseChange.html#TauCeti.AlgebraicGeometry.LineBundleClass.numericallyTrivial_pullback_iff_of_isPullback) and nefness are unchanged by any extension of the ground field. This is §0.3 in full, and it makes geometric-fibre tests available.
- **Surjections detect positivity** — Pulling back along a surjection detects [nefness](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IntersectionNumber/Nef/Pullback.html#TauCeti.AlgebraicGeometry.LineBundleClass.isNef_pullback_iff_of_surjective), relative numerical triviality, and [membership in the relative nef cone](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IntersectionNumber/Nef/Cone.html#TauCeti.AlgebraicGeometry.LineBundleClass.relRealNumericalPullback_mem_relNefCone_iff). This covers §0.6 and the descent clause of §1.5.
- **Testing on regular curves** — On a proper scheme over a field, a class is [numerically trivial](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IntersectionNumber/Nef/Normalization.html#TauCeti.AlgebraicGeometry.LineBundleClass.numericallyTrivial_iff_forall_isRegular) exactly when its degree vanishes along every map from a regular proper integral curve, and nef exactly when those degrees are nonnegative.

### Notable definitions and infrastructure

- **The cone of curves and its dual.** [NE(X/S)](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IntersectionNumber/CurveCone.html#TauCeti.AlgebraicGeometry.LineBundleClass.relCurveCone) lives in N₁(X/S) and pushes forward with the projection formula. The [relative nef cone](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IntersectionNumber/Nef/Cone.html#TauCeti.AlgebraicGeometry.LineBundleClass.relNefCone) is its dual. Closedness and duality with the closure of NE are proved under a finite-dimensionality hypothesis.
- **Relative semiampleness.** [Relative semiampleness](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Semiample/Relative.html#TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelySemiample) is defined by global generation over the preimages of affine opens. It is local on the base, stable under pullback, and implies relative nefness.
- **The section algebra.** The [section algebra](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/SectionAlgebra.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.sectionAlgebra) ⊕ₙ f_*Lⁿ commutes with flat base change. A relatively globally generated L comes with a [morphism to its relative Proj](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/ProjectiveMap/SectionAlgebra.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.toRelativeProjSectionAlgebra).

### Roadmap coverage

- **Layer 0 is partial.** §§0.3, 0.4 and 0.6 are done, and so is most of §§0.1 and 0.7. Still missing are the geometric index d_C (§0.2), closed-point testing (§0.5) and the Cartier-divisor normalization form.
- **Layer 1 is partial.** §1.1 is done. §1.4 has N₁, NE, the pairing and pushforward. §1.5 has the nef cone, pullback and descent along surjections, and base-change and geometric-fibre tests. Both sections still need finite-dimensionality for closedness and duality, and §1.5 lacks the closed-point normalization test and ℝ-Cartier forms. Nothing has started for §§1.2–1.3 or §1.6. §1.7 has only the semiample case of the curve-positivity criterion.
- **Layer 3 is partial.** §3.2 is done. §3.3 has relative semiampleness and the section algebra but not the ℚ-Cartier forms. §3.1 lacks geometric connectedness of contraction fibres. §§3.4–3.8 have not started.
- **Layer 4 is partial.** §4.1 and the intersection matrices of §4.3 are largely in place. The classification of surface contractions and the descent statements of §§4.2 and 4.4–4.10 are missing.
- **Layer 5 is partial.** Only §5.6, and only for line bundles.
- **Layer 2 is untouched.** The tree has Picard schemes for some curves and for finite morphisms, but not for proper schemes over a field.

## The frontier

- **Closed-point testing (§0.5).** Its input §0.3 is now proved. What remains is the specialization of degrees over a DVR. This would also remove the closed-points hypothesis from the relative cone criteria and give the closed-point form of §1.5.
- **Numerical Néron–Severi and finite rank (§§1.2–1.3).** The task is to prove that Num(X/k) is free of finite rank. This would discharge the finite-dimensionality hypothesis on which the closedness of the nef cone and its duality with the closure of NE now rest.
- **Projective contractions (§3.4).** The section algebra and its map to relative Proj exist. Finite generation over a field, the fact that φ_L is a contraction, and the identification of the curves it contracts as those of degree zero all remain.
- **The ℚ-Cartier form of §5.6, and §§5.1–5.5.** Line-bundle descent is done. Restriction of numerical classes to the special fibre over a DVR has not begun.
- **Picard scheme of a proper scheme over a field (§2.1).** Murre–Oort representability is still absent, and it gates all of Layer 2.
