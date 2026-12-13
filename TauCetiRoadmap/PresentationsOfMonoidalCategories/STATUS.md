<!--tauceti-status:v1 {"roadmap":"PresentationsOfMonoidalCategories","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4","ts":"2026-12-07T06:26:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the monoidal structure on the model (1.2), standard bases, base change and Grothendieck ring (1.3), the model-level pentagon reductions and constructors (1.4)","state":"partial"},{"id":"Layer 2","remaining":"monoidal reconstruction and the round trip (2.3), and the model's fusion coefficients equal to N (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"6bc19cc2eafb2ba1697544f779286b6e334bf35d365f9f559e2bb02dd40da1e3","roadmap":"PresentationsOfMonoidalCategories","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4"}-->
# Status: PresentationsOfMonoidalCategories

This file documents the status of the PresentationsOfMonoidalCategories roadmap up until `361a4da` (2026-12-07T06:26:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the algebraic data, is done. Layer 1 has the model as a linear category and the abstract associahedron lemma, but not the model's monoidal structure. Layer 2 has extraction, a linear (not yet monoidal) reconstruction, and most of the comparison with abelian definitions. Gauge classification, braidings, rigidity and pivotal structures (Layers 3 to 6) have not begun.

### Named results

- **Extraction of F-symbols** — for a split simple family in a monoidal linear category with a normalized fusion basis, exactly one system of F-symbols expresses the associator in those bases, and over a nontrivial commutative ring the multiplicities are the ranks of the fusion spaces ([`FusionBasis.existsUnique_fSymbols`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Extraction.html#TauCeti.FusionBasis.existsUnique_fSymbols)).
- **Linear reconstruction** — any category with a split simple family is `R`-linearly equivalent to the model category, by an equivalence sending each model simple to the corresponding `S_a`; the equivalence does not yet carry a monoidal structure ([`Reconstruction.equivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Reconstruction.html#TauCeti.FSymbols.Reconstruction.equivalence)).
- **Split simple families over a field** — in an abelian category over a field, a family of pairwise non-isomorphic objects is a split simple family exactly when the category is finite semisimple, the family represents the simple classes bijectively, and every simple object has one-dimensional endomorphisms ([`isSplitSimpleFamily_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Semisimple/SplitSimpleFamily.html#TauCeti.isSplitSimpleFamily_iff)).
- **The model is abelian over a field** — by Jannsen's criterion: it is additive, idempotents split, and endomorphism rings are semisimple. It is also finite semisimple ([`Model.instAbelian`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Abelian.html#TauCeti.FSymbols.Model.instAbelian)).
- **The associahedron lemma** — for a tensor bifunctor with a natural associator, any one of the six pentagon faces of the five-object associahedron follows from the other five; the outer pair is stated as an equivalence given the other four ([`pentagonAt_tensor_outer_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Associahedron.html#CategoryTheory.Functor.pentagonAt_tensor_outer_iff)).

### Notable definitions and infrastructure

- **The model category** ([`FSymbols.Model`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model.html#TauCeti.FSymbols.Model)) — graded finite bases with grade-wise matrices over `R`, `R`-linear with finite biproducts.
- **Pre-F-symbols** ([`PreFSymbols`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Pre.html#TauCeti.PreFSymbols)) — invertible F-matrices with the triangle, with the pentagon as a separate predicate at fixed outer indices. The monoidal structure and the reductions of 1.4 are to be stated over this pentagon-free data.
- **Relabeling and base change** ([`FSymbols.reindex`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Transport.html#TauCeti.FSymbols.reindex), [`FSymbols.map`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Transport.html#TauCeti.FSymbols.map)) — transport of F- and R-symbols along isomorphisms of fusion rules and along ring homomorphisms.

### Roadmap coverage

Layer 0 is done: the data (0.1), now split into pre-F-symbols and F-symbols, relabeling and base change (0.2), and the consequences of invertibility (0.3). The README's analogous pre-R-symbols with pointwise hexagon predicates, and its `ℤ/2` pentagon and hexagon checks, are not established in the material here. Layer 1 is partial. The model category (1.1) is done. Of 1.4, only the abstract associahedron lemma is done. Its specialization to the model, the generator reductions and the constructors from generators are absent, as are the monoidal structure (1.2) and the standard bases, base-change functor and Grothendieck ring (1.3). Layer 2 is partial. Split simple families (2.1) and extraction (2.2) are done. Reconstruction (2.3) exists only as a linear equivalence, without the round trip. The abelian comparison (2.4) is done except for the identification of the model's fusion coefficients with `N`. Layers 3 to 6 are untouched.

## The frontier

- **The monoidal structure on the model (1.2)** — the tensor product from the multiplicities and the associator from `F` and `Finv`, first as a pentagon-free structure for pre-F-symbols and then as a monoidal category for F-symbols. Every remaining layer depends on it.
- **Generator reductions of the pentagon (1.4)** — with the associahedron lemma in place, what remains is identifying the pentagon on simples of the model with the pre-F-symbol pentagon predicate, additivity in each argument, the fourth- and first-slot reductions, and the constructors from generators. This needs only the pentagon-free part of 1.2.
- **Fusion coefficients of the model (2.4)** — show that the fusion coefficients of the model over a field are `N`, which closes the abelian comparison. This needs the tensor product of 1.2.
- **Monoidal reconstruction and the round trip (2.3)** — upgrade the linear equivalence to a monoidal one, and show that extracting from a model with its standard bases returns the original F-symbols. This needs 1.2 and the standard bases of 1.3.
- **The gauge group (3.1)** — relabelings exist. What remains is normalized gauges, their action on F-symbols, and the monoidal equivalence between a model and its gauge transform. This needs 1.2.
