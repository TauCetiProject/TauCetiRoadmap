<!--tauceti-status:v1 {"roadmap":"FiniteTensorAndExactModuleCategories","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the k-linear finite algebra model and transported covers (0.1); tensor exactness (0.2); finite Eilenberg–Watts (0.3); finite Deligne product (0.4); FP theory (0.5)","state":"partial"},{"id":"Layer 1","remaining":"module functors/transformations with coherence, module-variable exactness from rigidity, finite right algebra-object modules with presentations","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"9c10d7ec25dc89e2246051375bad5e8e60129f437d4dd65614d6f5e10f833ec6","roadmap":"FiniteTensorAndExactModuleCategories","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: FiniteTensorAndExactModuleCategories

This file documents the status of the FiniteTensorAndExactModuleCategories roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the base of Layer 0 exists. There is a finite-category interface, and finiteness can be recognised from one projective generator, whose existence is also proved. The rest of Layer 0 has not begun: the finite algebra model, tensor exactness, finite Eilenberg–Watts, the non-semisimple Deligne product and Frobenius–Perron theory. Exact module categories, internal Homs and reconstruction (Layers 2–3) have no roadmap-specific results.

### Named results

- **Recognising a finite category from one projective separator.** A linear abelian category is finite exactly when it has a projective separator with suitably finite Hom spaces out of it. A companion version asks for a projective generator with a finite-dimensional endomorphism algebra. ([`isFiniteLinear_iff_exists_projective_separator`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/Finite.html#TauCeti.isFiniteLinear_iff_exists_projective_separator), [`isFiniteLinear_iff_exists_projective_generator`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/Finite.html#TauCeti.isFiniteLinear_iff_exists_projective_generator))
- **The projective generator built from simple quotients.** Suppose subobject lattices are coatomic, there are enough projectives and there are finitely many simple classes. Then a sum of projectives mapping onto the simple representatives is a projective generator. This is the first step of README §0.1, proved without projective covers. ([`exists_projective_separator_of_finite_simpleClasses`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Generator/Simple.html#TauCeti.exists_projective_separator_of_finite_simpleClasses))
- **Projective separators are detected by simples.** Under the same lattice hypothesis, a projective object is a separator if and only if it maps onto every simple object. ([`isSeparator_iff_forall_exists_epi_simple`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Generator/Simple.html#TauCeti.isSeparator_iff_forall_exists_epi_simple))
- **Finite-dimensional algebras give finite categories.** Finitely generated modules over a finite-dimensional algebra form a finite category, the model that §0.1 is meant to identify every finite category with. ([`isFiniteLinear_fgModuleCat`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FGModuleCat/Finite.html#TauCeti.isFiniteLinear_fgModuleCat))

### Notable definitions and infrastructure

- **The finite-category interface** [`IsFiniteLinear`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/Finite.html#TauCeti.IsFiniteLinear) is the native counterpart of the predicate in `Suggested.lean`. It already transfers along linear equivalences and implies essential smallness, which is what the finite algebra model and the transport of covers will need.
- **Separator finiteness lemmas.** An Artinian separator [forces finitely many simple classes](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Generator/Simple.html#CategoryTheory.IsSeparator.finite_simpleClasses). In a Noetherian abelian category every object [has a presentation by two finite biproducts](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Generator/Noetherian.html#CategoryTheory.IsSeparator.presented_biproduct_eq_top) of copies of a separator. These are the finite free presentations that §0.3 calls for.

### Roadmap coverage

Layer 0 is partial. In §0.1 the generator construction and the finiteness interface are done. Still missing are the `k`-linear equivalence with finite modules over the generator's endomorphism algebra and the transport of covers and hulls along it. A search of the tree finds nothing for §§0.2–0.5. Tensor exactness and duality for finite tensor categories have not been started. The only Eilenberg–Watts theorem in the tree is the one for full module categories over bimodules. The only Deligne product is the semisimple, formal-biproduct one with a bilinear universal property. The only Frobenius–Perron theory is the fusion-category version. Layer 1 is partial only in the weakest sense. The library can [transport an action along an equivalence](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/Transport.html#CategoryTheory.Equivalence.transportMonoidalLeftAction), but nothing gives exactness in the module variable from rigidity or finite right modules over an algebra object with presentations. Layers 2 and 3 are untouched. The tree has no exact-module predicate, no projective/injective theorem for exact module categories, no module-functor exactness and no representability of the action internal Hom.

## The frontier

- **The finite algebra model (§0.1).** The projective generator now exists. What remains is the `k`-linear equivalence of the category with finite-dimensional right modules over its endomorphism algebra, through `Hom(P,-)`, together with transport of projective covers and injective hulls along it. The ordinary progenerator and Morita results already in the tree are the supplier.
- **Tensor exactness and duality (§0.2).** Tensoring is exact on both sides by rigid adjunctions, a projective tensored with anything is projective, and projectives and injectives agree in a finite tensor category. None of this is started.
- **Finite Eilenberg–Watts (§0.3).** This is the statement that right-exact functors between finite-dimensional module categories are tensoring with a bimodule, deduced via the two-term biproduct presentations above. It gives representability and adjoint existence for finite categories, which Layers 2–3 depend on.
- **Finite Deligne product (§0.4).** The product for non-semisimple finite categories, with its right-exact universal property. The existing semisimple product does not cover it. It depends on §§0.1–0.3.
- **Exact module categories (Layer 2).** The projective-action predicate, projective iff injective, and exactness of module functors. These need Layer 1's module functors and the adjoint existence of §0.3.
