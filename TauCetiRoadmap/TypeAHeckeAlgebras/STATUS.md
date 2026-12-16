<!--tauceti-status:v1 {"roadmap":"TypeAHeckeAlgebras","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Ram's formula χ^λ(ζ_μ) = ⟨q_μ, s_λ⟩ (§1.7) and the positive-real parabolic Pieri rule (§1.10)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.6 support restrictions, the unit-circle classification (§3.7), GNS carriers (§3.12), countable models and exhaustion (§§3.14–3.15), universal C*-algebras","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"2974580f86b2eef4a9f2c28f67808d2b06b8fe739a27d24ee23fe31ded041223","roadmap":"TypeAHeckeAlgebras","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: TypeAHeckeAlgebras

This file documents the status of the TypeAHeckeAlgebras roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is complete, and Wenzl's classification of positive Markov traces at real parameters, the core of Layer 3, is now proved as a single equivalence. Layer 1 lacks only Ram's character formula and the positive-real Pieri rule. Layer 3 still lacks the unit-circle classification, the countable atomic models and their exhaustion, and the C⋆-algebraic carriers. Layer 4 has not begun.

### Named results

- **The semisimplicity criterion** — over a field, the finite Hecke algebra is semisimple exactly when `[1]_Q ⋯ [n]_Q ≠ 0` ([`TauCeti.TypeAHeckeAlgebra.isSemisimpleRing_typeAHeckeAlgebra_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/Criterion.html#TauCeti.TypeAHeckeAlgebra.isSemisimpleRing_typeAHeckeAlgebra_iff)).
- **The semisimple quotient at every parameter** — over a field, `Hₙ(q)` modulo its Jacobson radical is a product of matrix algebras, one for each partition whose Specht form is nonzero ([`TauCeti.TypeAHeckeAlgebra.nonempty_quotient_jacobson_algEquiv_pi_matrix`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Radical.html#TauCeti.TypeAHeckeAlgebra.nonempty_quotient_jacobson_algEquiv_pi_matrix)).
- **Ocneanu's theorem** — for every parameter `z` there is exactly one normalized Markov trace on the infinite type-A Hecke algebra ([`TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace/Basic.html#TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace)).
- **The HOMFLY comparison** — when `q − q⁻¹` is a unit, the braid invariant of every normalized Hecke Markov trace is a specialization of the reduced HOMFLY polynomial ([`TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Hecke/Homfly.html#TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace)).
- **Wenzl's classification at real parameters** — for real nonzero q, including `q = ±1`, the Ocneanu trace is positive exactly when its projection parameter lies in [Wenzl's set](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/WenzlParam/Basic.html#TauCeti.positiveMarkovSet), the closed interval between `1/(1+Q)` and `Q/(1+Q)` together with the discrete values `a_d(Q)` ([`TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace_nonneg_iff_of_isSelfAdjoint`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace/Positive.html#TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace_nonneg_iff_of_isSelfAdjoint)).

### Notable definitions and infrastructure

- **Murphy's cellular basis** ([`TauCeti.TypeAHeckeAlgebra.murphyCellularBasis`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Cellular.html#TauCeti.TypeAHeckeAlgebra.murphyCellularBasis)) makes the Specht modules cell modules over every commutative ring. This is what lets the module theory reach roots of unity.
- **Ram's deformed power sums** ([`TauCeti.ramPsum`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/PowerSum/Ram.html#TauCeti.ramPsum)) are the symmetric functions on the right side of Ram's formula. On positive letters they are the [atomic traces of cycle words](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/CycleBlock.html#TauCeti.TypeAHeckeAlgebra.atomicTrace_cycleWord_eq_aeval_ramPsum).
- **Continuous Young projectors on the shuffle carrier.** On the shuffle module of the regular representation, a central Young projector times right multiplication by a path idempotent is an orthogonal projection, continuous through `Q = 1`, whose [rank does not depend on the positive parameter](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Shuffle/Regular/Projector.html#TauCeti.TypeAHeckeAlgebra.rank_regularShuffleYoungProjector_mul_regularShuffleRightProjector_eq). This lets the Pieri rule be transported from `Q = 1`.

### Roadmap coverage

- **Layer 1 is partial.** §§1.2–1.6, 1.8 and 1.9 are done. In §1.9 the `Q = 1` sign change of masks is the [unsigned shuffle module as symmetric-group induction](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Shuffle/GroupAlgebra.html#TauCeti.TypeAHeckeAlgebra.unsignedShuffleGroupAlgebraOneEquiv). §1.7 has its symmetric functions but not the formula. §1.10, the Hecke Pieri rule, is not proved.
- **Layer 2 is done.**
- **Layer 3 is partial.** Done:
  - the involutions and the Jones quotient;
  - Wenzl's projection and the `a_d` values;
  - the hyperbolic identities;
  - the collapsing regimes and `τ = 0`;
  - the main equivalence of §3.6;
  - the ℓ² R-matrix of §3.10;
  - the generator-level Jimbo comparison of §3.11.

  §3.13 is proved only for atomic traces. Missing:
  - §3.6's row and column support restrictions and its `Q = 1` generating identity;
  - all of §3.7;
  - the GNS carriers of §3.12;
  - the countable models of §3.14 and the exhaustion of §3.15;
  - the universal C⋆-algebras of §3.9.
- **Layer 4 is untouched.**

## The frontier

- **The positive-real Pieri rule (§1.10).** The rank of `z_Λ B_ν` is now known to be constant in Q. What remains is to compute it at `Q = 1` as `f^Λ` on horizontal strips and 0 otherwise, and to deduce the decomposition. The symmetric-group input is in the tree as [induction adding a horizontal strip](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/Pieri.html#Nat.Partition.inductionProduct_spechtCharacter_trivial).
- **Ram's formula (§1.7).** What remains is `χ^λ(ζ_μ) = ⟨q_μ, s_λ⟩` on a generic semisimple fibre. It needs the Hall form and the power-sum presentation from SchurWeyl §§7.5–7.6.
- **Countable models and exhaustion (§§3.13–3.15).** Still missing are the cycle-trace generating identity with residual mass for general traces, the countable signed ℓ² models realizing the whole interval at `Q ≠ 1`, and the theorem `exists_signedCheckedRep_trace_eq_ocneanuTrace` that every positive trace comes from such a model. Layer 4 depends on these.
- **Positive Markov traces at unit-circle parameters (§3.7).** Only the unit-circle involution exists. The alcove path algebra, its positivity and necessity have not started.
- **Finishing the balanced regimes (§3.9).** The universal C⋆-algebras still need to be identified with `C({0,1}^ℕ)` and ℂ². The exclusion for τ in `(1/4, 1)` also needs §3.7.
