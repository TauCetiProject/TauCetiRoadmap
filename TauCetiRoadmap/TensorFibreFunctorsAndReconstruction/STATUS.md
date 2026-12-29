<!--tauceti-status:v1 {"roadmap":"TensorFibreFunctorsAndReconstruction","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"integrality of simple FP dimensions and its extension to all objects; nonsemisimple FPdim(C) via projective covers not found upstream","state":"untouched"},{"id":"Layer 1","remaining":"quasi-tensor comparisons, normalization, and existence/uniqueness of the underlying functor Hom(P,-)","state":"untouched"},{"id":"Layer 2","remaining":"End(F) as a quasi-Hopf algebra, C ≃ Rep_fd(H) up to twist, and the twisted-double comparison","state":"untouched"},{"id":"Layer 3","remaining":"morphisms, separable commuting bases exchanged by S, regularity, finite antipode bijectivity and duality; the representation tensor product (3.2)","state":"partial"},{"id":"Layer 4","remaining":"Frobenius separability tensor, weak Hopf model from a semisimple module category, and the reconstruction criterion","state":"untouched"}],"readme_sha":"735f603187a41684a638fa8ac8afeff599675db20a06e5a52a0db609bf5378a4","roadmap":"TensorFibreFunctorsAndReconstruction","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: TensorFibreFunctorsAndReconstruction

This file documents the status of the TensorFibreFunctorsAndReconstruction roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 3 has begun. Weak bialgebras and weak Hopf algebras are now defined, with their source and target counital maps, the comparison with ordinary Hopf algebras, and finite products. Quasi-fibre functors, quasi-Hopf reconstruction and separable-base reconstruction (Layers 1, 2 and 4) have not started, and the tree index holds none of this roadmap's own Layer 0 integrality material.

### Named results

- **Unital coproduct versus multiplicative counit** — in a weak bialgebra, the coproduct is unital exactly when the counit is multiplicative ([`comul_one_eq_one_iff_counit_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/WeakBialgebra/Basic.html#TauCeti.WeakBialgebra.comul_one_eq_one_iff_counit_mul)). This is half of the ordinary Hopf criterion in README §3.1.
- **Weak Hopf algebras with unital structure are Hopf** — a weak Hopf algebra whose coproduct and counit are unital is a Hopf algebra with the same antipode ([`WeakHopfAlgebra.toHopfAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/WeakHopfAlgebra/Basic.html#TauCeti.WeakHopfAlgebra.toHopfAlgebra)). In the other direction, every Hopf algebra is a weak Hopf algebra ([`ofHopfAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/WeakHopfAlgebra/Basic.html#TauCeti.WeakHopfAlgebra.ofHopfAlgebra)).
- **Functions on a finite set are genuinely weak** — with two or more points, the coproduct of the function algebra does not send 1 to 1⊗1 ([`Pi.comul_one_ne_one`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Pi.html#Pi.comul_one_ne_one)), yet the algebra is a weak Hopf algebra whose antipode is the identity. This is the discrete case of the README's groupoid-algebra test example.

### Notable definitions and infrastructure

- **Weak Hopf algebras** ([`TauCeti.WeakHopfAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/WeakHopfAlgebra/Basic.html#TauCeti.WeakHopfAlgebra), over [`TauCeti.WeakBialgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/WeakBialgebra/Basic.html#TauCeti.WeakBialgebra)) — these carry the weak counit axioms and all three antipode equations, as [EGNO] Definition 7.23.1 asks. They are the objects that Layer 3's representation category and Layer 4's reconstruction will produce.
- **Source and target counital maps** ([`sourceCounit`](https://taucetiproject.org/docs/TauCeti/Algebra/WeakBialgebra/Basic.html#TauCeti.WeakBialgebra.sourceCounit), [`targetCounit`](https://taucetiproject.org/docs/TauCeti/Algebra/WeakBialgebra/Basic.html#TauCeti.WeakBialgebra.targetCounit)) — these come with idempotence, unitality, counit invariance, and the fact that the legs of `Δ(1)` lie in their images. The base algebras `H_s` and `H_t` will be built from these maps, and the representation tensor product will use them as well.
- **Finite products** ([`WeakHopfAlgebra.instPi`](https://taucetiproject.org/docs/TauCeti/Algebra/WeakHopfAlgebra/Pi.html#TauCeti.WeakHopfAlgebra.instPi)) — the structure maps and antipode are computed componentwise. This prepares the weak Hopf models over the commutative base `kⁿ` that §4.2 calls for.

### Roadmap coverage

Layer 3 is partial. In §3.1 the definitions are in place, along with the counital maps and their idempotence. The ordinary Hopf specialization is there too, through the unital-coproduct criterion and its consequence for the counit when the structure map is injective. Still open in §3.1: homomorphisms and transport, commutation of the base images, separability of the bases and their exchange by the antipode, regularity, and antipode bijectivity and duality in finite dimension. §3.2, the representation tensor product, has not begun. Layers 1, 2 and 4 are untouched: the tree index has no quasi-fibre functors, no quasi-Hopf structures and no Frobenius separability tensor in this roadmap's sense. Layer 0 is also untouched. Fusion-category Frobenius–Perron theory exists upstream ([`TauCeti.frobeniusPerronDim`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.html#TauCeti.frobeniusPerronDim)), but neither the projective-cover formula for nonsemisimple categories nor an integrality predicate appears in the index.

## The frontier

- **Base algebras of a weak Hopf algebra** — show that the images of the source and target counital maps commute, are separable subalgebras and are exchanged by the antipode ([BNS] Theorem 2.10, Proposition 2.11). This needs nothing beyond what is now in the tree.
- **Morphisms and regularity** — define weak Hopf homomorphisms and transport, the regularity condition `S²=id` on the minimal weak Hopf subalgebra, and antipode bijectivity and the dual weak Hopf structure in finite dimension.
- **Groupoid algebras** — the README's multi-object groupoid test has only its discrete case, the functions on a finite set. A groupoid with nontrivial arrows would test the weak unit more seriously.
- **Representation tensor product (§3.2)** — define the tensor product as the image of `Δ(1)` on `V⊗W`, take the target base as unit, and factor the forgetful functor through base bimodules. This depends on the base-algebra item above.
- **Integrality and quasi-fibre functors (Layers 0–1)** — these wait on the nonsemisimple Frobenius–Perron theory from FiniteTensorAndExactModuleCategories §0.5, which the index does not show yet, and on that roadmap's finite Deligne products.
