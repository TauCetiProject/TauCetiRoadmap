<!--tauceti-status:v1 {"roadmap":"TensorMoritaAndCentres","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"mixed-algebra (A,B) actions and finite-setting coequalizer hypotheses for §0.1; the module-functor/bimodule equivalence of §0.2","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"6778a453aba99ea5b4a84e95797b859f2876e50d81e10ca6ca2a2c4bec27c457","roadmap":"TensorMoritaAndCentres","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: TensorMoritaAndCentres

This file documents the status of the TensorMoritaAndCentres roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 0 has started: one-sided modules are now identified with bimodules over the trivial monoid. Nothing has started on the module-functor/bimodule equivalence, dual categories, Morita composition or the braided-centre criterion, so the summit theorem is far off.

### Notable definitions and infrastructure

- **One-sided modules as bimodules** — left `A`-modules are bimodules over `A` and the trivial monoid ([`Bimod.leftModEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Mod/OneSided.html#Bimod.leftModEquivalence)), and right `B`-modules, as left modules in the monoidal opposite, are bimodules over the trivial monoid and `B` ([`Bimod.rightModEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Mod/OneSided.html#Bimod.rightModEquivalence)). Both match up the regular modules. This is the right-module comparison that Layer 0 needs before relative tensor products can be stated for right modules.
- **The monoidal category of `R`-bimodules** — Tau Ceti's [`Bimod.monoidalCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Bimod.html#Bimod.monoidalCategory) is the equal-algebra balanced tensor product that the roadmap takes as given. It assumes coequalizers and tensor-preservation hypotheses, which have not yet been derived from the finite abelian rigid setting.
- **Module functors in general** — the tree has left-linear (equivariant) functors for monoidal actions, closed under composition ([`Functor.LeftLinear.comp`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/LinearFunctor.html#CategoryTheory.Functor.LeftLinear.comp)), together with equivariant natural transformations. They are the natural vocabulary for `Fun_C(M,N)`, but nothing yet relates them to bimodules.

### Roadmap coverage

Layer 0 is partial. §0.1 has the right-module comparison, built on the existing equal-algebra bimodule tensor product. It still needs the mixed-algebra `(A,B)` action interfaces and a derivation of the coequalizer and preservation hypotheses in the finite setting. §0.2, the equivalence between right-exact module functors and bimodules, has not begun. Layers 1 and 2 are untouched: the tree index has no dual tensor category `Fun_C(M,M)`, no double-dual comparison, no relative module-category tensor product and no Morita witness. Layer 3's own constructions are untouched too. The tree does have supplier material: the half-braiding centre is abelian ([`Center.instAbelian`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Abelian.html#CategoryTheory.Center.instAbelian)) and rigid, and there is an induction functor into it for fusion categories ([`Center.induction`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Induction/Basic.html#CategoryTheory.Center.induction)). By the README's own account, that is the semisimple specialization, not the nonsemisimple right adjoint `R` that §3.1 needs.

## The frontier

- **Mixed-algebra relative tensor products (§0.1)** — `(A,B)`-bimodule actions on `M ⊗_B N` for distinct algebras, and their compatibility with the new one-sided comparisons. Also needed: the coequalizer and tensor-preservation hypotheses, derived from finite abelian rigidity rather than assumed.
- **Module functors versus bimodules (§0.2)** — the equivalence between right-exact module functors from right `A`-modules to right `B`-modules and `(A,B)`-bimodules, on objects and natural transformations, with composition matching relative tensor product. It needs §0.1 and the reconstruction and exactness results from FiniteTensorAndExactModuleCategories.
- **The dual tensor category (§1.1)** — finite abelian, linear, monoidal and rigid structure on `Fun_C(M,M)`, with duals from adjoint module functors, and a proof that its unit is simple exactly when `M` is indecomposable. It is blocked on Layer 0.
- **Relative Deligne products of module categories (§2.1)** — `M ⊠_C N` with its balanced universal property, realized through algebra models. It needs Layer 0 and the finite Deligne product from FiniteTensorAndExactModuleCategories.
- **The finite central algebra (§3.1)** — the right adjoint `R` of the forgetful functor from the centre in the nonsemisimple case, `A = R(𝟙)` and `C ≃ RightMod_{Z(C)}(A)`. The fusion-case induction functor does not supply this.
