<!--tauceti-status:v1 {"roadmap":"EuclideanJordanAlgebras","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"bundled Jordan homomorphisms, subalgebras and finite products (§0.1), and the models ℝⁿ and Herm_n(K)","state":"partial"},{"id":"Layer 1","remaining":"the scalar extension K ⊗ J as a commutative Jordan algebra (§1.1)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"P(xⁿ) = P(x)ⁿ, invertibility, the fundamental formula, the trace inner product, the cone of squares, homogeneity and faces","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"simplicity and uniqueness of the summands in §6.1, the Peirce constant (§6.2), ranks one and two (§6.3), the matrix models (§6.4)","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"ee13230ba6eae0a867a5dbf8a14dff5001853f8fe2fc47577c981c4e4b385d8b","roadmap":"EuclideanJordanAlgebras","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: EuclideanJordanAlgebras

This file documents the status of the EuclideanJordanAlgebras roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The theory of a single element is nearly finished. The one-element spectral theorem and the Euclidean condition are both proved, so only the scalar extension of §1.1 is open in Layer 1. Three later layers have started. Spin factors are built, the quadratic representation is defined, and a formally real algebra is shown to split into minimal ideals. Jordan frames and rank (Layer 2), the cone of squares, Koecher and Koecher–Vinberg, and the sequential product have not begun.

### Named results

- **The Euclidean condition** — a finite-dimensional unital Jordan algebra over a real closed field is formally real exactly when it has a positive definite symmetric form making every multiplication operator self-adjoint: [`formallyReal_iff_exists_associativeForm`](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/Euclidean.html#TauCeti.Jordan.formallyReal_iff_exists_associativeForm). It comes with the equivalence of formal reality and [positive definiteness of the trace form](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/Euclidean.html#TauCeti.Jordan.isFormallyReal_iff_posDef_traceForm).
- **The spectral theorem for one element** — every element is a combination, with distinct coefficients, of a complete system of orthogonal idempotents, uniquely up to reindexing: [`spectralResolution`](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/Spectral.html#TauCeti.Jordan.spectralResolution). The [polynomial functional calculus](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Smeval/Spectral.html#TauCeti.NatPowAssoc.smevalRingHom_eq_sum) `f(x) = Σ f(μ) p_μ` follows from it. Both hold over any real closed field.
- **The simple decomposition** — a finite-dimensional formally real Jordan algebra over a real closed field is the internal direct sum of its finitely many minimal nonzero ideals: [`simpleDecomposition`](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/SimpleDecomposition.html#TauCeti.Jordan.simpleDecomposition).
- **Spin factors are Euclidean** — the spin factor of a symmetric form satisfies the Jordan identity, and it is [formally real](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/SpinFactor.html#TauCeti.Jordan.SpinFactor.isFormallyReal) when the form is positive definite.
- **Power-associativity of Jordan algebras** — in a commutative Jordan algebra without 2-torsion, powers satisfy `xᵐ ∘ xⁿ = xᵐ⁺ⁿ` and their multiplication operators commute: [`natPowAssoc`](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/PowerAssoc.html#TauCeti.Jordan.natPowAssoc).

### Notable definitions and infrastructure

- **Complete systems and spectral idempotents.** [`IsCompleteSystem`](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/Spectral.html#TauCeti.Jordan.IsCompleteSystem) is the object that Jordan frames will refine. Its members are linearly independent, combinations of them multiply coordinatewise, and the [spectral idempotents](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Smeval/Spectral.html#TauCeti.NatPowAssoc.spectralIdempotent) of an element form one. The analytic inputs that §2.3's compactness argument needs are also in place: the [nonzero idempotents form a compact set](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Algebra/Idempotent.html#TauCeti.isCompact_setOf_isIdempotentElem_and_ne_zero), and coefficients are bounded by the operator norm.
- **Jordan ideals.** [`IsJordanIdeal`](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/Ideal.html#Submodule.IsJordanIdeal) has a lattice structure, and orthogonal complements for self-adjoint forms are again ideals. This is the base for simplicity and §6.2.
- **The quadratic representation.** [`quadratic`](https://taucetiproject.org/docs/TauCeti/Algebra/Jordan/Quadratic.html#TauCeti.Jordan.quadratic) is `P(x) = 2L_x² − L_(x²)`, with `P(x)e = x²`, `P(e) = 1`, homogeneity of degree two, and self-adjointness for associative forms.

### Roadmap coverage

**Layer 1** is done except for the scalar extension `K ⊗ J` of §1.1; the index has no Jordan structure on a tensor product.

**Layer 0** is partial. Spin factors are done, including the indefinite counterexample and the `IsSpinFactor` predicate. Bundled Jordan homomorphisms, subalgebras, finite products, `ℝⁿ` and `Herm_n(K)` are absent from the index.

**Layer 3** is partial. Only the definition and elementary identities of `P` exist. Missing are `P(xⁿ) = P(x)ⁿ`, invertibility, the fundamental formula, the trace inner product `B`, the cone of squares, homogeneity and faces.

**Layer 6** is partial. §6.1 has the ideals and the decomposition. It does not yet have a simplicity predicate, simplicity of the summands, uniqueness, or the decomposition of the invariants. §6.2–6.4 are untouched.

**Layers 2, 4, 5 and 7** are untouched. Searches for Jordan frames, primitive idempotents, rank, the spectral trace, Koecher's theorem and effect algebras found nothing.

## The frontier

- **The simple summands (§6.1).** Define simple EJAs. Prove that each minimal ideal is one, with its own unit, and that the decomposition is unique up to permutation. The ideal lattice and orthogonal complements are already in place.
- **Primitive idempotents and Jordan frames (§2.1).** Characterize primitivity by `J_1(c) = ℝc` and refine complete systems to frames by induction on dimension. Treating Peirce spaces as EJAs with their own unit needs the subalgebras of §0.1.
- **Jordan homomorphisms, subalgebras and products (§0.1).** Build these on the existing polarization lemma, then the matrix models `Herm_n(K)` of §0.2.
- **Rank and the frame spectral theorem (§2.3).** The compactness and norm bounds it uses have landed. It waits on §2.1 and §2.2.
- **The fundamental formula (§3.1).** Its route goes through inverses and the exponential in a frame, so it is blocked on Layer 2, especially §2.5.
