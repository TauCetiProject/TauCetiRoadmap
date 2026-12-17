<!--tauceti-status:v1 {"roadmap":"EuclideanJordanAlgebras","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"bundled Jordan homomorphisms and inverses, subalgebras, finite products, and the models ℝⁿ, Herm_n(K) and spin factors","state":"partial"},{"id":"Layer 1","remaining":"the scalar extension K ⊗ J (§1.1) and §1.3: trace-form positivity and the associative-form criterion for formal reality","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"ee13230ba6eae0a867a5dbf8a14dff5001853f8fe2fc47577c981c4e4b385d8b","roadmap":"EuclideanJordanAlgebras","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: EuclideanJordanAlgebras

This file documents the status of the EuclideanJordanAlgebras roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first headline result, the spectral theorem for one element, is proved, along with the power-associativity it rests on, so most of Layer 1 is done. The Euclidean condition of §1.3 and the scalar extension of §1.1 are open. Layer 0 has only its polarization lemma, and Layers 2 to 7 have not begun: there are no Jordan frames, rank, quadratic representation, cone of squares, Koecher or Koecher–Vinberg theorem, simple decomposition or sequential product.

### Named results

- **The spectral theorem for one element** — in a finite-dimensional formally real Jordan algebra over a real closed field, every element is a combination, with distinct coefficients, of a complete system of orthogonal idempotents: [`spectralResolution`](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/Spectral.html#TauCeti.Jordan.spectralResolution). This is §1.2, over any real closed field and not only ℝ.
- **Uniqueness of the spectral resolution** — two such decompositions of the same element agree up to reindexing: [`spectralResolution_unique`](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/Spectral.html#TauCeti.Jordan.spectralResolution_unique). The idempotents are Lagrange polynomials in the element, so they lie in the span of its powers.
- **Minimal polynomials split with simple roots** — in a formally real power-associative algebra over a real closed field, the minimal polynomial of an element [splits](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Smeval/Spectral.html#TauCeti.NatPowAssoc.splits_minpoly) and is [squarefree](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Smeval/Spectral.html#TauCeti.NatPowAssoc.squarefree_minpoly). This is the README's “no nilpotents, no complex factors” step.
- **Power-associativity of Jordan algebras** — the powers of an element of a commutative Jordan algebra without 2-torsion satisfy `xᵐ ∘ xⁿ = xᵐ⁺ⁿ`, and the multiplication operators of these powers commute: [`natPowAssoc`](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/PowerAssoc.html#TauCeti.Jordan.natPowAssoc).
- **Square-preserving maps preserve products** — an additive map between commutative products that preserves squares preserves all products, under mild cancellation hypotheses: [`AddHomClass.map_mul_of_map_mul_self`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/Hom.html#AddHomClass.map_mul_of_map_mul_self). This is the first statement of §0.1.

### Notable definitions and infrastructure

- **Complete systems.** [`IsCompleteSystem`](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/Spectral.html#TauCeti.Jordan.IsCompleteSystem) is a finite family of nonzero, pairwise orthogonal idempotents summing to the unit. It is the object that Jordan frames (§2.1) will refine and that the Peirce decomposition of §2.2 will be indexed by. Unital multiplicative maps carry complete systems to complete systems once zero images are dropped.
- **Evaluation and the minimal polynomial.** [`smevalRingHom`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Smeval/Minpoly.html#TauCeti.NatPowAssoc.smevalRingHom) evaluates polynomials at an element of any power-associative algebra. Its range is the span of the powers, and [`minpoly`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Smeval/Minpoly.html#TauCeti.NatPowAssoc.minpoly) generates its kernel, with degree equal to the dimension of that span. This is the setting in which §2.3 defines rank and regular elements.
- **Supplied before the roadmap.** The Peirce decomposition at one idempotent ([`peirceSpace`](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/Peirce.html#TauCeti.Jordan.peirceSpace)) and the associative trace form [`traceForm`](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/TraceForm.html#TauCeti.Jordan.traceForm) are the inputs to §1.3 and §2.1.

### Roadmap coverage

Layer 0 is partial. §0.1 has the square-to-product lemma, but the index has no bundled real Jordan homomorphisms, subalgebras or finite products, and none of the models `ℝⁿ`, `Herm_n(K)` or spin factors. Tau Ceti's Jordan star maps between complex star algebras are a different notion and do not provide these. Layer 1 is partial. §1.2 is done, and §1.1 is done except for the scalar extension `K ⊗ J`, for which the index has nothing. §1.3 has not begun: the index has no positivity of the trace form and no associative-form criterion for formal reality. Layers 2 through 7 are untouched. Searches of the index for Jordan frames, rank, the quadratic representation, the cone of squares, Koecher's theorem, Jordan ideals and simple algebras, effect algebras and the sequential product found nothing.

## The frontier

- **The Euclidean condition (§1.3).** Prove `Tr L_p ≥ 1` for a nonzero idempotent from the Peirce eigenvalues, deduce positive definiteness of the existing trace form from the spectral theorem, and prove that formal reality is equivalent to having an associative positive definite form. All of the inputs are in place.
- **Primitive idempotents and Jordan frames (§2.1).** Refine complete systems to Jordan frames by induction on dimension, and characterize primitivity by `J_1(c) = ℝ c`. Treating the Peirce spaces as EJAs needs the subalgebras of §0.1.
- **Jordan homomorphisms, subalgebras and products (§0.1).** Build bundled real-linear product-preserving maps on the polarization lemma, then subalgebras with their own unit and finite products.
- **The models (§0.2).** `Herm_n(K)` as a real subspace of `SymAlg`, with formal reality and the dimension formula, and spin factors. These need only §0.1 and Mathlib.
- **Scalar extension (§1.1).** Prove that `K ⊗ J` is a commutative Jordan algebra over `K`. This is the last part of §1.1 and is needed for the generic minimal polynomial in §2.4.
