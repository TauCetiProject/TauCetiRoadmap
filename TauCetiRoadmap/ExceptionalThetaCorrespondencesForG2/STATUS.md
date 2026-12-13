<!--tauceti-status:v1 {"roadmap":"ExceptionalThetaCorrespondencesForG2","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"conjugacy of null subspaces and flags, Aut(O) as pinned split G2, stabilizers in 0.5, and sections 0.3, 0.4, 0.6-0.10","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"f450511ea467b3aa0a90d4fc7a71542c3658ea9bb0846d5fec03d43c76ee3845","roadmap":"ExceptionalThetaCorrespondencesForG2","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ExceptionalThetaCorrespondencesForG2

This file documents the status of the ExceptionalThetaCorrespondencesForG2 roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the octonion geometry at the base of Layer 0 has started: the elementary theory of octonion automorphisms and the dimension bound for null subspaces are in place, while the algebraic group G₂, the conjugacy of null subspaces and all of the representation theory in Layers 1 to 10 have not begun.

### Named results

- **The dimension bound for null subspaces** — a subspace of the imaginary split octonions in which every product vanishes has dimension at most two. This is proved over every field, more general than the roadmap's characteristic-zero statement ([`IsNullSubspace.finrank_le_two`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/NullSubspace.html#TauCeti.Octonion.IsNullSubspace.finrank_le_two)).
- **Existence of null planes** — the span of the upper Zorn vector e₀ and the lower Zorn vector e₁ is a two-dimensional null subspace over any nontrivial commutative ring, so the bound is sharp ([`exists_isNullSubspace_finrank_eq_two`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/NullSubspace.html#TauCeti.Octonion.exists_isNullSubspace_finrank_eq_two)).
- **Faithfulness on the imaginary octonions** — an automorphism of 𝕆 is determined by its action on the seven-dimensional trace-zero part, over every commutative ring, because the imaginary octonions generate 𝕆 ([`restrictImaginary_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Automorphism.html#TauCeti.Octonion.restrictImaginary_injective)).
- **The long-root SL₃ inside Aut(𝕆)** — a matrix A in SL₃ acts on the split octonions through A on one vector entry and its inverse transpose on the other, and this gives an injective homomorphism into the automorphism group ([`specialLinearAut_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Automorphism.html#TauCeti.Octonion.specialLinearAut_injective)).
- **Automorphisms preserve the octonion structure** — they preserve the norm, the trace and conjugation, and map the imaginary octonions onto themselves; together with nullity being automorphism-invariant, this is the input for the orbit statements to come ([`norm_map_of_mem_automorphismGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Automorphism.html#TauCeti.Octonion.norm_map_of_mem_automorphismGroup)).

### Notable definitions and infrastructure

- **The automorphism group of a non-associative algebra**, the unit- and product-preserving linear equivalences. It is the carrier for the F-points of G₂ in §0.1, and comes with the fact that automorphisms agreeing on a generating set are equal ([`automorphismGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Algebra/AutomorphismGroup.html#TauCeti.automorphismGroup)).
- **Null subspaces**, the predicate for §0.2: imaginary and closed under products in the strong sense that every ordered product vanishes. Null lines are exactly the spans of octonions with trace and norm zero ([`IsNullSubspace`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/NullSubspace.html#TauCeti.Octonion.IsNullSubspace)).
- **Base change of the split octonions**, which identifies the scalar extension of the Zorn model with the Zorn model over the larger ring, compatibly with multiplication. §0.1 needs this to evaluate the automorphism functor on arbitrary, including nonreduced, algebras ([`baseChangeEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/BaseChange.html#TauCeti.Octonion.baseChangeEquiv)).

### Roadmap coverage

Layer 0 is partial. In §0.1 the elementary automorphism API is done: the group, preservation of trace, norm and imaginary part, and rigidity on a spanning set. The represented group scheme and its pinned identification with split G₂ are missing. In §0.2 the definition, the norm-zero property, automorphism invariance and the dimension bound are done, but conjugacy of equal-dimensional null subspaces and of null flags is not. The long-root SL₃ of §0.5 exists as a subgroup of automorphisms, but it has not been identified as the stabilizer of F×F, and the unitary SU₃ stabilizers are absent. Sections 0.3, 0.4 and 0.6 to 0.10 have nothing yet. Layers 1 through 10, from the normalized inducing families through the exceptional minimal representations, Jacquet filtrations, the E₆ and E₇ correspondences, the dichotomy, the trichotomy and the global lifts, are untouched.

## The frontier

- **Conjugacy of null subspaces (§0.2)** — show that any two null subspaces of the same dimension, and any two incident null line-plane flags, are conjugate under octonion automorphisms. The dimension bound, the explicit null plane and the long-root SL₃ elements are in place for the reduction to standard Zorn vectors, but short-root operations will also be needed.
- **Stabilizers of quadratic subalgebras (§0.5)** — identify the long-root SL₃ with the pointwise stabilizer of the split subalgebra F×F, construct the setwise stabilizer SL₃⋊C₂, and treat the quasi-split SU₃ for a quadratic field.
- **Aut(𝕆) as split G₂ (§0.1)** — represent the automorphism functor by a smooth connected affine group and compare it with the Chevalley pinning, with the trace kernel as its seven-dimensional module. The base-change comparison is ready, but this needs pinned Chevalley groups from ReductiveGroups Layer 9.
- **The parabolics P and Q (§0.3)** — define them as stabilizers of a null plane and a null line and compute their radicals. This waits on §0.2's orbit statements and on the algebraic group above.
- **Parameter bookkeeping in Layer 0 (§§0.4, 0.6–0.10)** — the binary-cubic Fourier data, the complex dual-group inclusions, local parameters, component groups and the PGSp₆ Jordan model are largely independent of the octonion work and could proceed in parallel.
