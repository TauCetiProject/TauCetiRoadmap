<!--tauceti-status:v1 {"roadmap":"TypeAHeckeAlgebras","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Ram's formula χ^λ(ζ_μ) = ⟨q_μ, s_λ⟩ (§1.7); in §1.10, the l = 0 case at positive q and the orthogonal decomposition inside Sh_k(S^ν)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.6's Q = 1 generating identity, the unit-circle classification (§3.7), GNS carriers (§3.12), countable models and exhaustion (§§3.14–3.15), universal C*-algebras","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"2974580f86b2eef4a9f2c28f67808d2b06b8fe739a27d24ee23fe31ded041223","roadmap":"TypeAHeckeAlgebras","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: TypeAHeckeAlgebras

This file documents the status of the TypeAHeckeAlgebras roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is complete, and Wenzl's classification of positive Markov traces at real parameters is proved. Layer 1 now has the positive-real parabolic Pieri rule, but not Ram's character formula. Layer 3 is missing the unit-circle classification, the countable atomic models and their exhaustion, and the C⋆-algebraic carriers. Layer 4 has not begun.

### Named results

- **The semisimplicity criterion** — over a field, the finite Hecke algebra is semisimple exactly when `[1]_Q ⋯ [n]_Q ≠ 0` ([`TauCeti.TypeAHeckeAlgebra.isSemisimpleRing_typeAHeckeAlgebra_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/Criterion.html#TauCeti.TypeAHeckeAlgebra.isSemisimpleRing_typeAHeckeAlgebra_iff)).
- **Ocneanu's theorem** — for every parameter `z` there is exactly one normalized Markov trace on the infinite type-A Hecke algebra ([`TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace/Basic.html#TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace)).
- **The HOMFLY comparison** — when `q − q⁻¹` is a unit, the braid invariant of every normalized Hecke Markov trace is a specialization of the reduced HOMFLY polynomial ([`TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Hecke/Homfly.html#TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace)).
- **Wenzl's classification at real parameters** — for real nonzero q, including `q = ±1`, the Ocneanu trace is positive exactly when its projection parameter lies in [Wenzl's set](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/WenzlParam/Basic.html#TauCeti.positiveMarkovSet), the closed interval between `1/(1+Q)` and `Q/(1+Q)` together with the discrete values `a_d(Q)` ([`TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace_nonneg_iff_of_isSelfAdjoint`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace/Positive.html#TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace_nonneg_iff_of_isSelfAdjoint)).
- **The positive-real parabolic Pieri rule** — for real `q > 0` and a partition ν of `n + 1`, the shuffle module `Sh_k(S^ν)` modelling `Ind(triv_k ⊠ S^ν)` is isomorphic to the product of the seminormal blocks `S^Λ` over the horizontal strips Λ/ν, each occurring once ([`TauCeti.TypeAHeckeAlgebra.exists_linearEquiv_pi_seminormalBlockRep_shuffleRep`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Shuffle/Pieri.html#TauCeti.TypeAHeckeAlgebra.exists_linearEquiv_pi_seminormalBlockRep_shuffleRep)).

### Notable definitions and infrastructure

- **Murphy's cellular basis** ([`TauCeti.TypeAHeckeAlgebra.murphyCellularBasis`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Cellular.html#TauCeti.TypeAHeckeAlgebra.murphyCellularBasis)) makes the Specht modules cell modules over every commutative ring. This lets the module theory reach roots of unity, and it gives the [semisimple quotient at every parameter](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Radical.html#TauCeti.TypeAHeckeAlgebra.nonempty_quotient_jacobson_algEquiv_pi_matrix).
- **Continuous Young projectors on the shuffle carrier.** On the shuffle module of the regular representation, a central Young projector times a right path projector is an orthogonal projection that varies continuously through `Q = 1`. Its rank is [`f^Λ` on horizontal strips and zero otherwise](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Shuffle/Pieri.html#TauCeti.TypeAHeckeAlgebra.rank_regularShuffleYoungProjector_mul_regularShuffleRightProjector) at every positive parameter. This carries the Pieri rule from `Q = 1` to all `Q > 0`.
- **Seminormal blocks as a decomposition tool.** A finite-dimensional representation of the split Hecke algebra has a [multiplicity-free decomposition](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/Decomposition.html#TauCeti.TypeAHeckeAlgebra.exists_linearEquiv_pi_seminormalBlockRep) into seminormal blocks once the images of the central Young idempotents have the right dimensions. At parameter one these blocks [carry the Specht characters](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/Character.html#TauCeti.TypeAHeckeAlgebra.character_groupRepresentationEquiv_seminormalBlockRep_one). Together with the [Schur elements](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/SchurElement.html#TauCeti.TypeAHeckeAlgebra.schurElement), they turn character computations into module isomorphisms.

### Roadmap coverage

- **Layer 1 is partial.** §§1.2–1.6, 1.8 and 1.9 are done. §1.10 is done except for two pieces: the case `l = 0` at positive real q, and the orthogonal form of the decomposition inside `Sh_k(S^ν)`. §1.7 has Ram's deformed power sums but not the formula itself.
- **Layer 2 is done.**
- **Layer 3 is partial.** The following are done:
  - the involutions and the Jones quotient;
  - Wenzl's projection and the `a_d` values;
  - the hyperbolic identities;
  - the collapsing regimes and `τ = 0`;
  - the §3.6 equivalence with its row and column support;
  - the ℓ² R-matrix of §3.10;
  - the generator-level Jimbo comparison of §3.11.

  §3.13 is proved only for atomic traces. The following are missing:
  - the `Q = 1` generating identity of §3.6;
  - all of §3.7 beyond the unit-circle involution;
  - the GNS carriers of §3.12;
  - the countable models of §3.14 and the exhaustion of §3.15;
  - the universal C⋆-algebras of §3.9.
- **Layer 4 is untouched.** The algebraic shifted-tail inclusion exists, but the von Neumann tail algebras of §4.1 do not.

## The frontier

- **Finishing the Pieri rule (§1.10).** Two pieces remain. The first is the case `l = 0` at positive real q. The second is the orthogonal decomposition of `Sh_k(S^ν)` into its Young summands, beyond the linear isomorphism.
- **Ram's formula (§1.7).** What remains is `χ^λ(ζ_μ) = ⟨q_μ, s_λ⟩` on a generic semisimple fibre. The tree has no Hall form on symmetric functions yet; SchurWeyl §§7.5–7.6 is to supply it.
- **Countable models and exhaustion (§§3.13–3.15).** Three things are missing. One is the generating identity for general traces, with its `Q = 1` form owed to §3.6. Another is the countable signed ℓ² models at `Q ≠ 1`. The third is `exists_signedCheckedRep_trace_eq_ocneanuTrace`. Layer 4 depends on these.
- **Positive Markov traces at unit-circle parameters (§3.7).** Only the unit-circle involution exists. The alcove path algebra, its positivity and the necessity direction have not started.
- **Finishing the balanced regimes (§3.9).** The universal C⋆-algebras still need to be identified with `C({0,1}^ℕ)` and ℂ². The exclusion of τ in `(1/4, 1)` also waits on §3.7.
