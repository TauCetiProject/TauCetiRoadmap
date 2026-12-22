<!--tauceti-status:v1 {"roadmap":"TypeAHeckeAlgebras","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Ram's formula χ^λ(ζ_μ) = ⟨q_μ, s_λ⟩ (§1.7); the positive-real Pieri decomposition (§1.10), whose q = 1 case and rank constancy are done","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.6's Q = 1 generating identity, the unit-circle classification (§3.7), GNS carriers (§3.12), countable models and exhaustion (§§3.14–3.15), universal C*-algebras","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"2974580f86b2eef4a9f2c28f67808d2b06b8fe739a27d24ee23fe31ded041223","roadmap":"TypeAHeckeAlgebras","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: TypeAHeckeAlgebras

This file documents the status of the TypeAHeckeAlgebras roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is complete. Wenzl's classification of positive Markov traces at real parameters is proved, with the support of its discrete traces. Layer 1 lacks Ram's character formula and the positive-real Pieri rule, whose `q = 1` case is proved. Layer 3 is missing the unit-circle classification, the countable atomic models and their exhaustion, and the C⋆-algebraic carriers. Layer 4 has not begun.

### Named results

- **The semisimplicity criterion** — over a field, the finite Hecke algebra is semisimple exactly when `[1]_Q ⋯ [n]_Q ≠ 0` ([`TauCeti.TypeAHeckeAlgebra.isSemisimpleRing_typeAHeckeAlgebra_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/Criterion.html#TauCeti.TypeAHeckeAlgebra.isSemisimpleRing_typeAHeckeAlgebra_iff)).
- **Ocneanu's theorem** — for every parameter `z` there is exactly one normalized Markov trace on the infinite type-A Hecke algebra ([`TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace/Basic.html#TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace)).
- **The HOMFLY comparison** — when `q − q⁻¹` is a unit, the braid invariant of every normalized Hecke Markov trace is a specialization of the reduced HOMFLY polynomial ([`TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Hecke/Homfly.html#TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace)).
- **Wenzl's classification at real parameters** — for real nonzero q, including `q = ±1`, the Ocneanu trace is positive exactly when its projection parameter lies in [Wenzl's set](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/WenzlParam/Basic.html#TauCeti.positiveMarkovSet), the closed interval between `1/(1+Q)` and `Q/(1+Q)` together with the discrete values `a_d(Q)` ([`TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace_nonneg_iff_of_isSelfAdjoint`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace/Positive.html#TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace_nonneg_iff_of_isSelfAdjoint)).
- **The parabolic Pieri rule at `q = 1`** — for a module with the character of `S^ν`, the equivariant maps from its shuffle module `Sh_k` to `S^μ` form a one-dimensional space on horizontal strips μ/ν, and there are none otherwise ([`TauCeti.TypeAHeckeAlgebra.finrank_intertwiningMap_shuffleRep_one`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Shuffle/Character.html#TauCeti.TypeAHeckeAlgebra.finrank_intertwiningMap_shuffleRep_one)).

### Notable definitions and infrastructure

- **Murphy's cellular basis** ([`TauCeti.TypeAHeckeAlgebra.murphyCellularBasis`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Cellular.html#TauCeti.TypeAHeckeAlgebra.murphyCellularBasis)) makes the Specht modules cell modules over every commutative ring. This lets the module theory reach roots of unity, and it gives the [semisimple quotient at every parameter](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Radical.html#TauCeti.TypeAHeckeAlgebra.nonempty_quotient_jacobson_algEquiv_pi_matrix).
- **Continuous Young projectors on the shuffle carrier.** On the shuffle module of the regular representation, a central Young projector times right multiplication by a path idempotent is an orthogonal projection, continuous through `Q = 1`, and its [rank does not depend on the positive parameter](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Shuffle/Regular/Projector.html#TauCeti.TypeAHeckeAlgebra.rank_regularShuffleYoungProjector_mul_regularShuffleRightProjector_eq). This rank is now identified with the [dimension of a Young summand](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Shuffle/Seminormal.html#TauCeti.TypeAHeckeAlgebra.finrank_range_shuffleRep_seminormal_eq) of the shuffle of a simple module, which is how the Pieri rule leaves `Q = 1`.
- **Schur elements and seminormal characters.** The [Schur element](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/SchurElement.html#TauCeti.TypeAHeckeAlgebra.schurElement) `c_μ` is the inverse canonical trace of a path idempotent. The canonical trace [expands as `∑_μ c_μ⁻¹ χ^μ`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/SchurElement.html#TauCeti.TypeAHeckeAlgebra.canonicalTrace_eq_sum_inv_schurElement_mul_seminormalCharacter).

### Roadmap coverage

- **Layer 1 is partial.** §§1.2–1.6, 1.8 and 1.9 are done. §1.7 has Ram's deformed power sums but not the formula itself. §1.10 has the `q = 1` multiplicities, Young-summand dimensions constant in Q, and the `q = 1` shuffle as parabolic induction, but not the positive-real decomposition.
- **Layer 2 is done.**
- **Layer 3 is partial.** The following are done:
  - the involutions and the Jones quotient;
  - Wenzl's projection and the `a_d` values;
  - the hyperbolic identities;
  - the collapsing regimes and `τ = 0`;
  - the §3.6 equivalence, with the trace at `a_k` [supported on at most k rows](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace/Support.html#TauCeti.TypeAHeckeAlgebra.ocneanuTrace_toInfinite_mul_seminormalCentralIdempotent_eq_zero_of_lt_colLen) and the trace at `a_(−k)` on at most k columns;
  - the ℓ² R-matrix of §3.10;
  - the generator-level Jimbo comparison of §3.11.

  §3.13 is proved only for atomic traces. The following are missing:
  - the `Q = 1` generating identity of §3.6;
  - all of §3.7;
  - the GNS carriers of §3.12;
  - the countable models of §3.14 and the exhaustion of §3.15;
  - the universal C⋆-algebras of §3.9.
- **Layer 4 is untouched.**

## The frontier

- **The positive-real Pieri rule (§1.10).** What remains is to read off `rank(z_Λ B_ν) = f^Λ` on horizontal strips, and 0 otherwise, from the `q = 1` intertwiner count. Then transport it to every `Q > 0` and state `Ind(triv_k ⊠ S^ν) ≅ ⊕ S^Λ` with its orthogonal decomposition, including k = 0 and l = 0.
- **Ram's formula (§1.7).** What remains is `χ^λ(ζ_μ) = ⟨q_μ, s_λ⟩` on a generic semisimple fibre. The tree has no Hall form on symmetric functions yet; SchurWeyl §§7.5–7.6 is to supply it.
- **Countable models and exhaustion (§§3.13–3.15).** Missing: the generating identity for general traces (with its `Q = 1` form, owed to §3.6), the countable signed ℓ² models at `Q ≠ 1`, and `exists_signedCheckedRep_trace_eq_ocneanuTrace`. Layer 4 depends on these.
- **Positive Markov traces at unit-circle parameters (§3.7).** Only the unit-circle involution exists. The alcove path algebra, its positivity and necessity have not started.
- **Finishing the balanced regimes (§3.9).** The universal C⋆-algebras still need to be identified with `C({0,1}^ℕ)` and ℂ². The exclusion of τ in `(1/4, 1)` also waits on §3.7.
