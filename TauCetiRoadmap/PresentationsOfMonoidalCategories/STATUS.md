<!--tauceti-status:v1 {"roadmap":"PresentationsOfMonoidalCategories","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the monoidal structure on the model (1.2), standard bases, base-change functor and Grothendieck ring (1.3), pentagon generator reductions (1.4)","state":"partial"},{"id":"Layer 2","remaining":"monoidal reconstruction and the round trip (2.3), and the comparison with abelian field-based definitions (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"0ef7e6d948d6b2af440df9ef696215deaee696659759f553c45547bd2e566b21","roadmap":"PresentationsOfMonoidalCategories","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: PresentationsOfMonoidalCategories

This file documents the status of the PresentationsOfMonoidalCategories roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the algebraic data, is done. Layer 1 has the model as a linear category but not yet its monoidal structure. Layer 2 has extraction of F-symbols and a reconstruction equivalence that is linear but not yet monoidal. Gauge classification, braidings, rigidity and pivotal structures (Layers 3 to 6) have not begun.

### Named results

- **Extraction of F-symbols** — for a split simple family in a monoidal linear category with a normalized fusion basis, exactly one system of F-symbols expresses the associator in those bases, and over a nontrivial commutative ring the multiplicities are the ranks of the fusion spaces ([`FusionBasis.existsUnique_fSymbols`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Extraction.html#TauCeti.FusionBasis.existsUnique_fSymbols)).
- **Linear reconstruction** — any category with a split simple family is `R`-linearly equivalent to the model category, by an equivalence sending each model simple to the corresponding `S_a`; the equivalence does not yet carry a monoidal structure ([`Reconstruction.equivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Reconstruction.html#TauCeti.FSymbols.Reconstruction.equivalence)).
- **The model's simples form a split simple family** — scalar endomorphisms, no maps between distinct simples, and every object a finite biproduct of them ([`Model.isSplitSimpleFamily_simple`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model.html#TauCeti.FSymbols.Model.isSplitSimpleFamily_simple)).
- **Associativity of the fusion rules** — over a nontrivial ring, F-symbols force `Σ_e N_{ab}^e N_{ec}^d = Σ_f N_{bc}^f N_{af}^d`, because the invertible matrix `F^{abc}_d` must be square ([`FSymbols.N_assoc`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Basic.html#TauCeti.FSymbols.N_assoc)); R-symbols force commutativity in the same way.
- **Braidability of group fusion rules** — for a finite monoid, the all-ones F-symbols carry R-symbols exactly when the monoid is commutative ([`RSymbols.nonempty_ofMul_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Basic.html#TauCeti.RSymbols.nonempty_ofMul_iff)).

### Notable definitions and infrastructure

- **The model category** ([`FSymbols.Model`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Model.html#TauCeti.FSymbols.Model)) — graded finite bases with grade-wise matrices over `R`, preadditive, `R`-linear, with finite biproducts and essentially small. The monoidal structure of 1.2 will be built on it.
- **Fusion bases** ([`TauCeti.FusionBasis`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Extraction.html#TauCeti.FusionBasis)) — a unit isomorphism and bases of the fusion spaces, normalized by the unitors. Changing them is what the gauge action of Layer 3 will record.
- **Relabeling and base change** ([`FSymbols.reindex`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Transport.html#TauCeti.FSymbols.reindex), [`FSymbols.map`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Transport.html#TauCeti.FSymbols.map)) — transport of F- and R-symbols along [isomorphisms of fusion rules](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/FSymbols/Transport.html#TauCeti.FusionRules.Equiv) and ring homomorphisms. The Layer 3 classification and reduction modulo a prime rest on this.

### Roadmap coverage

Layer 0 is done: the data (0.1), relabeling and base change with their functoriality (0.2), and the consequences of invertibility (0.3). The `ℤ/2` pentagon and hexagon checks are not established in the material here. Layer 1 is partial. The model category (1.1) is done, with its checks on Hom orthogonality and the zero ring. The monoidal structure (1.2), standard bases with the base-change functor and Grothendieck ring (1.3), and the generator reductions of the pentagon (1.4) are absent. Layer 2 is partial. Split simple families for the model (2.1) and extraction (2.2) are done. Reconstruction (2.3) exists only as a linear equivalence, without the monoidal structure or the round trip, and the comparison with abelian definitions (2.4) is absent. Layers 3 to 6 are untouched.

## The frontier

- **The monoidal structure on the model (1.2)** — the tensor product from the multiplicities and the associator from `F` and `Finv`, first as a `MonoidalCategoryStruct` for pre-F-symbols and then `MonoidalCategory` via `MonoidalCategory.ofTensorHom`. Every remaining layer depends on it.
- **Monoidal reconstruction and the round trip (2.3)** — upgrade the linear equivalence to a monoidal one, and show that extracting from a model with its standard bases returns the original F-symbols. This needs 1.2 and the standard bases of 1.3.
- **Generator reductions of the pentagon (1.4)** — the associahedron lemma, and the reduction of the pentagon to the equations with a generator in the fourth or first slot. This needs only the pentagon-free part of 1.2.
- **The gauge group (3.1)** — relabelings now exist. What remains is normalized gauges, their action on F-symbols, and the monoidal equivalence between a model and its gauge transform. This needs 1.2.
- **The `ℤ/2` and semion checks** — the pentagon forcing `(F^{111}_1)² = 1`, and the absence of R-symbols over `ℤ` for `F^{111}_1 = −1`.
