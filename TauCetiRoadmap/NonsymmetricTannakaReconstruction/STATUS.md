<!--tauceti-status:v1 {"roadmap":"NonsymmetricTannakaReconstruction","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"left duals of finite comodules from a bijective antipode (§0.2) and Coeff(ᘁM) = S⁻¹(Coeff(M))","state":"partial"},{"id":"Layer 1","remaining":"coring reconstruction over a base, the coend presentation and Mathlib-coend comparison, functoriality as an equivalence, pro-finite dual, ind-completion","state":"partial"},{"id":"Layer 2","remaining":"bialgebroids and nonsymmetric bialgebra, antipode and bijective-antipode reconstruction; only the braided commutative case exists","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§6.1 transported to fibered categories; §§6.2–6.5 sub-bialgebra dictionary, quotient Hopf algebras, finite generation, pro-finite structure","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"40a9e52eec5b3ef7f71a56dbc8281e094b999333c5bd2dca3e984e5b5280abcb","roadmap":"NonsymmetricTannakaReconstruction","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: NonsymmetricTannakaReconstruction

This file documents the status of the NonsymmetricTannakaReconstruction roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The coalgebra-map end of the subcategory dictionary is in place: §6.1's injectivity criterion, image factorization and bijectivity criterion are proved, along with most of the coefficient-subcoalgebra API of Layer 0. Everything that needs a coend has not begun. That covers coring reconstruction over a base, the explicit coend coalgebra, nonsymmetric bialgebra and Hopf reconstruction, braidings, twists, gradings and bi-Galois objects.

### Named results

- **The injectivity criterion for coalgebra maps** — a coalgebra map over a field is injective exactly when corestriction on finite comodules is full and lifts every subobject of a corestricted comodule to a subobject upstairs. This is Deligne–Milne, Proposition 2.21(a), without commutativity ([`CoalgHom.injective_iff_full_and_subobject_closed`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Finite/Corestrict/Injective.html#CoalgHom.injective_iff_full_and_subobject_closed)).
- **The bijectivity criterion** — a coalgebra map is bijective exactly when corestriction is an equivalence of categories. This is the corollary §1.2 asks for ([`CoalgHom.bijective_iff_corestrict_isEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Finite/Corestrict/Injective.html#CoalgHom.bijective_iff_corestrict_isEquivalence)).
- **The image factorization** — the subquotients of corestricted finite comodules are exactly the comodules that come from the image coalgebra. Corestriction factors through that image ([`CoalgHom.exists_mono_epi_iff_essImage_corestrict`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Finite/Corestrict/Image.html#CoalgHom.exists_mono_epi_iff_essImage_corestrict)).
- **The finite hull of a comodule** — the subquotients of finite sums of copies of `M` form exactly the category of finite comodules over the coefficient coalgebra of `M` ([`TauCeti.FGComoduleCat.subquotientHullEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Finite/Corestrict/EssImage.html#TauCeti.FGComoduleCat.subquotientHullEquivalence)).
- **Abelian reconstruction over a field** — the tree already holds the theorem this roadmap builds on: an essentially small abelian category with an exact faithful fiber functor is equivalent to finite comodules over a coalgebra. That coalgebra is built as a directed colimit of duals of finite hull algebras ([`CategoryTheory.Functor.reconstructionEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Tannaka/Reconstruction/Equivalence.html#CategoryTheory.Functor.reconstructionEquivalence)). The README assigns this theorem to MotivesAndAlgebraicCycles.

### Notable definitions and infrastructure

- **Corestriction to the image** ([`CoalgHom.corestrictRangeRestrictIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Finite/Corestrict/Image.html#CoalgHom.corestrictRangeRestrictIso)) splits every corestriction into a surjective part and an injective part. §6.2's dictionary between subcategories and sub-bialgebras will be phrased through it.
- **Subcategories cut out by a subcoalgebra.** Comodules with coefficients in a subcoalgebra are exactly the essential image of corestriction from it, and that image is closed under subquotients ([`TauCeti.Subcoalgebra.essImage_corestrict_subtypeCoalgHom_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Finite/Corestrict/EssImage.html#TauCeti.Subcoalgebra.essImage_corestrict_subtypeCoalgHom_iff)). Together with the existing criterion that a finite hull [is monoidal exactly when its coefficients are closed under multiplication](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Finite/SubquotientHull.html#TauCeti.FGComoduleCat.isMonoidal_subquotientHull_iff), this is the raw material for §6.2.

### Roadmap coverage

**Layer 0 is partial.** §0.1 is done: corestriction is now [linear](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Finite/Corestrict/Exact.html#TauCeti.FGComoduleCat.instLinearCorestrict), and the monoidal structures come from elsewhere. §0.3 is done apart from the coefficients of left duals. A search found no left dual of finite comodules built from a bijective antipode (§0.2).

**Layer 1 is partial.** Abelian reconstruction over a field exists in its finite-hull form, and the bijectivity corollary of §1.2 has landed. A search found none of the following:

- coring reconstruction over a base algebra (§1.0);
- the coend presentation of the coalgebra and its comparison with Mathlib's coend;
- functoriality as an equivalence of categories, including the coalgebra-isomorphism statement;
- the pro-finite dual and the finite case;
- the ind-completion.

**Layer 6 is partial.** §6.1 is done for coalgebra maps but not yet transported to fibered categories, and §§6.2–6.5 have not begun.

**Layers 2, 3, 4, 5 and 7 are untouched.** The tree has a commutative bialgebra and Hopf algebra for braided, respectively rigid, fiber functors ([`CategoryTheory.Functor.instBialgebraReconstructionCoalgebra`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Tannaka/Reconstruction/Bialgebra.html#CategoryTheory.Functor.instBialgebraReconstructionCoalgebra)), but that is the symmetric theory the README places outside this roadmap. Searches found no bialgebroids, no coquasitriangular structures, no cocycle twists, nothing on Radford's projection theorem and no bi-Galois objects.

## The frontier

- **Left duals from a bijective antipode (§0.2).** Build the left dual of a finite comodule using `S⁻¹`, then prove `Coeff(ᘁM) = S⁻¹(Coeff(M))`. This would finish Layer 0.
- **The coend coalgebra (§1.1).** Present `Coend(ω)` by generators `[λ | v]` and identify it with the existing directed-colimit coalgebra and with Mathlib's coend. Also prove `Coend(forget) ≅ B` for an arbitrary coalgebra `B`. Every later layer is phrased in terms of this coend.
- **Functoriality and the strong form of reconstruction (§1.2).** Induced coalgebra maps of fibered morphisms, and the equivalence between fibered categories and coalgebras. This also unblocks transporting §6.1 to fibered categories.
- **Bialgebra reconstruction without symmetry (§§2.1–2.3).** The product on the coend from a strong monoidal `ω`, the monoidal equivalence, and an antipode from right duals. Only the braided, commutative case exists now.
- **Tensor subcategories and sub-bialgebras (§6.2).** Now within reach on top of §6.1, §0.3 and the monoidal-hull criterion: the order isomorphism between subquotient-closed monoidal subcategories and sub-bialgebras.
