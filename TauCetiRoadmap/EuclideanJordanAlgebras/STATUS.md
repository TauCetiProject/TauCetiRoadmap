<!--tauceti-status:v1 {"roadmap":"EuclideanJordanAlgebras","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Jordan homomorphisms, inverses, subalgebras, finite products, and the models Herm_n(K) and spin factors","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"ee13230ba6eae0a867a5dbf8a14dff5001853f8fe2fc47577c981c4e4b385d8b","roadmap":"EuclideanJordanAlgebras","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: EuclideanJordanAlgebras

This file documents the status of the EuclideanJordanAlgebras roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun. Layer 0 has its first lemma, that a map preserving squares preserves products, and nothing else from Layers 0 to 7 has landed. None of the five headline results is started: the spectral theorem, the symmetric cone of squares with Koecher's theorem, the Koecher–Vinberg theorem, the simple decomposition, and the sequential product.

### Notable definitions and infrastructure

- **Square-preserving maps preserve products.** [`AddHomClass.map_mul_of_map_mul_self`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/Hom.html#AddHomClass.map_mul_of_map_mul_self) is the polarization step of §0.1. It applies to additive maps between commutative products, distributive on both sides, whose target has cancellative addition and injective doubling. That covers real-linear maps between Jordan algebras, so bundled Jordan homomorphisms can be built on it. The intermediate step, [`AddHomClass.map_mul_add_mul_of_map_mul_self`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/Hom.html#AddHomClass.map_mul_add_mul_of_map_mul_self), recovers anticommutators from squares. Its self-adjoint companion, [`AddMonoidHom.map_mul_add_mul_of_isSelfAdjoint`](https://taucetiproject.org/docs/TauCeti/Algebra/Star/SelfAdjoint.html#AddMonoidHom.map_mul_add_mul_of_isSelfAdjoint), gives the same conclusion for self-adjoint elements when the map preserves their squares.
- **Supplied before the roadmap.** The README lists what Tau Ceti already had: the Peirce decomposition at one idempotent, the trace form `Tr L_(x∘y)` with its symmetry and associativity, and inner derivations. Layer 2 extends the Peirce decomposition to complete systems, and §1.3 adds positivity of the trace form.

### Roadmap coverage

Layer 0 is partial. Of §0.1, only the square-to-product lemma is proved. Jordan homomorphisms as a notion, inverses of bijective ones, subalgebras, finite products, and the models (`ℝⁿ`, `Herm_n(K)` for `K = ℝ, ℂ, ℍ`, spin factors) are all open. Layers 1 through 7 are untouched. Nothing has landed for power-associativity or the one-element spectral theorem, Jordan frames and rank, the quadratic representation and the cone of squares, order units and Koecher's theorem, Koecher–Vinberg, simple algebras, or effect algebras.

## The frontier

- **Jordan homomorphisms, subalgebras and products (§0.1).** Bundle real-linear product-preserving maps with identities, composition and extensionality. Then prove that a bijective one is unital with a Jordan inverse, give subalgebras and finite products their structure, and show that a unital subalgebra and a finite product of EJAs are EJAs. The polarization lemma is already in place.
- **The models (§0.2).** `Herm_n(K)` as a real subspace of `SymAlg` with formal reality and the dimension formula, and spin factors `ℝ × W` with the Jordan identity for every form and formal reality for positive definite ones. Needs only §0.1 and Mathlib.
- **Power-associativity (§1.1).** `xᵐ ∘ xⁿ = xᵐ⁺ⁿ` and commuting multiplication operators, from Mathlib's linearized Jordan identity, with no formal reality needed. This can proceed in parallel with the models.
- **The spectral theorem for one element (§1.2), then the Euclidean condition (§1.3).** This is the entry to Layer 2 and everything after it. §1.3 can lean on the existing Peirce decomposition and trace form.
- **Effect algebras (§7.1).** The abstract axioms need only Mathlib's ordered groups, so this is independent of the Jordan side. The sequential product of §7.3 waits on Layers 2 to 4.
