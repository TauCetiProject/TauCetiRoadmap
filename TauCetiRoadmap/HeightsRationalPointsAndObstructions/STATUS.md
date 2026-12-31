<!--tauceti-status:v1 {"roadmap":"HeightsRationalPointsAndObstructions","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.10 beyond curves; §0.15 morphism comparison; §0.14a; Weil machine §§0.16-0.17; general Néron-Tate heights and §§0.19-0.35","state":"partial"},{"id":"Layer 1","remaining":"all but §1.19's descent-map kernel, including the quartic Selmer description and Mordell-Weil","state":"partial"},{"id":"Layer 2","remaining":"all but §2.23 and the affine rational-point case of §2.27; no adelic points or Brauer-Manin pairing","state":"partial"},{"id":"Layer 3","remaining":"every named theorem; only cohomological inputs to §3.8f, nonabelian H1 finiteness and the quotient Q for §3.18c","state":"partial"},{"id":"Layer 4","remaining":"everything but §4.9b's Frobenius-power input, including Chevalley-Weil, Siegel and Mordell","state":"partial"},{"id":"Layer 5","remaining":"all but §5.5 and Boxall's abstract lemma, including formal torsion finiteness and Manin-Mumford","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"7183404c8eb810401de2b938814478952e445a7e60dd549e5ae369ce70a596ba","roadmap":"HeightsRationalPointsAndObstructions","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: HeightsRationalPointsAndObstructions

This file documents the status of the HeightsRationalPointsAndObstructions roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's theory of normalized heights is in place through base change, linear coordinate changes and morphisms given by forms. Weil's height machine and the general Néron–Tate height have not begun. Layers 1–5 now have first results or inputs, but none of their summits (Mordell–Weil, Brauer–Manin, Faltings, Manin–Mumford) has started.

### Named results

- **Base change of the normalized height** — over a finite extension K′ of a generalized global field K with the extended places, h_K′ = [K′:K]·h_K ([`normalizedHeight_extend`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/Extension/NormalizedHeight.html#Height.GeneralizedGlobalField.normalizedHeight_extend)).
- **Heights under morphisms given by forms** — forms of degree d with no common zero multiply h_K by d up to a bounded error, so they pull the height class back to d times itself ([`exists_abs_normalizedHeight_projectiveFormsMap_sub_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/ProjectiveForms.html#Height.GeneralizedGlobalField.exists_abs_normalizedHeight_projectiveFormsMap_sub_le)).
- **The Hasse norm theorem off one place** — in a cyclic extension of number fields, an element that is a local norm at every place but one is a global norm ([`mem_normGroup_of_forall_ne_finite`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/HasseNorm/OffOnePlace.html#IsDedekindDomain.HeightOneSpectrum.mem_normGroup_of_forall_ne_finite), [`mem_normGroup_of_forall_ne_infinite`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/HasseNorm/OffOnePlace.html#NumberField.InfinitePlace.mem_normGroup_of_forall_ne_infinite)).
- **Iskovskikh's equation has no rational point** — the equation y² + z² = (3 − x²)(x² − 2) has no rational solution. The proof evaluates the Hilbert symbol (−1, 3 − x²) at every place ([`Rat.sq_add_sq_ne_three_sub_sq_mul_sq_sub_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertSymbol/Iskovskikh.html#Rat.sq_add_sq_ne_three_sub_sq_mul_sq_sub_two)).
- **The elliptic canonical height as a Tate limit** — on a Weierstrass curve, the canonical height is Tate's limit of the naïve height along multiplication by any m ≥ 2 ([`canonicalHeight_eq_tateLimit`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Limit.html#WeierstrassCurve.Affine.Point.canonicalHeight_eq_tateLimit)).

### Notable definitions and infrastructure

- **The normalized height** ([`normalizedHeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/NormalizedHeight.html#Height.GeneralizedGlobalField.normalizedHeight)) is defined on tuples and projective points over the algebraic closure of a generalized global field. It is independent of the field of computation and Galois-invariant. Finite extensions of generalized global fields are again generalized global fields ([`extend`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/GeneralizedGlobalField/Extension/GeneralizedGlobalField.html#Height.GeneralizedGlobalField.extend)), the setting of every estimate above.
- **Height classes** ([`HeightClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Class.html#TauCeti.HeightClass)) are real functions modulo bounded ones. Weil's height machine is meant to take values here.
- **Finite rational rank** ([`HasFiniteRank`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dimension/FiniteRank.html#AddCommGroup.HasFiniteRank)) is characterized by division hulls of finitely generated subgroups. It is the hypothesis of finite-rank Mordell–Lang (§5.13).

### Roadmap coverage

**Layer 0 is partial.**
- **Done:** §§0.1–0.9, §§0.11–0.14 and §0.18. §§0.12 and 0.14 now hold for the normalized height, not only the relative one. A search found nothing for §0.11's comparison `absHeight_eq_absLogHeight₁`.
- **§0.15:** half done. The forms estimate holds for h_K, including the Veronese check. Missing: the comparison of morphisms whose O(1) pullbacks are isomorphic.
- **§0.10:** done for curves only. Function fields are not yet made generalized global fields, and nothing named `ofPolarization` exists.
- **Untouched:** §0.14a (apart from the projective Nullstellensatz certificate), §§0.16–0.17 and §§0.19–0.35.

**Layers 1 and 2 are partial.**
- **Layer 1:** §1.19's injectivity holds over any field: the two-isogeny descent map has kernel φ′E′(K). The quartic description of Selmer classes has not landed, and neither has anything for Mordell–Weil.
- **Layer 2:** §2.23 is done. §2.27 is done only for the affine chart: there are no adelic points, no Brauer–Manin pairing and no proper model.

**Layers 3, 4 and 5 are partial.**
- **Layer 3:** there are group-cohomology inputs to §3.8f, finiteness of nonabelian H¹, and the abstract index-times-kernel quotient Q, which is multiplicative, for §3.18c.
- **Layer 4:** only §4.9b's input: in a finitely generated extension of a perfect field, elements with p-power roots of every order are algebraic.
- **Layer 5:** §5.5 is done, and [Boxall's lemma](https://taucetiproject.org/docs/TauCeti/GroupTheory/Torsion/Displacement.html#TauCeti.exists_addOrderOf_pow_pow_smul_sub_eq) holds in abstract form.

**Layer 6 is untouched.** A search found no local-solubility or Hasse-principle predicates.

## The frontier

- **Comparison of morphisms (§0.15)** — show that morphisms to projective space with K-isomorphic O(1) pullbacks have boundedly different h_K. This needs the generated presentations of §0.14a.
- **The Selmer side of §1.19** — over ℚ with integral c and d, identify the Selmer classes with signed squarefree divisors d₁ of d whose quartics v² = d₁u⁴ + cu² + d/d₁ are everywhere soluble. Then identify the quotient by Kummer classes with Sha(E′)[φ′]. The quartic-to-point formula exists only for d₁ = 1.
- **Iskovskikh's surface as a Brauer–Manin counterexample (§2.27)** — the local invariant computations exist. What remains is the proper model, its adelic points and the Brauer–Manin pairing of §§2.12–2.13.
- **Function fields as generalized global fields (§0.10)** — finish excellence at all places of a curve's function field, register the family, then do the polarized higher-dimensional case.
- **Weil's height machine and Néron–Tate heights (§§0.14a, 0.16–0.21)** — the machine needs difference presentations with uniform local comparison and depends on ArakelovGeometryAndAbelianHeights §1.13. The general Néron–Tate height also needs [2]*L ≅ L⁴ from AbelianSchemesAndArithmeticModuli A1.4–A1.5.
