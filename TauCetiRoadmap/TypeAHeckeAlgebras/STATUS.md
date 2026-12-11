<!--tauceti-status:v1 {"roadmap":"TypeAHeckeAlgebras","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Ram's formula (§1.7), the shuffle-carrier projections of §1.9, and the positive-real Pieri rule (§1.10)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the §3.6 equivalence and Q = 1 sufficiency, countable atomic models (§3.14), the unit-circle classification (§3.7), GNS carriers, universal C*-algebras","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"b85bb9df599390c3e69ea43f82c7142cda55f58584e87ba94212c9816d81a03c","roadmap":"TypeAHeckeAlgebras","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: TypeAHeckeAlgebras

This file documents the status of the TypeAHeckeAlgebras roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is complete. Layer 1's module theory is in place over fields and at roots of unity. It still lacks Ram's formula itself, the shuffle-carrier half of the continuous Young projectors, and the Pieri rule. Layer 3 now has both directions of Wenzl's real-parameter classification for `Q ≠ 1`. It still lacks the countable atomic models, the unit-circle classification and the C⋆-algebraic carriers. Layer 4 has not begun.

### Named results

- **The semisimplicity criterion** — over a field, the finite Hecke algebra is semisimple exactly when `[1]_Q ⋯ [n]_Q ≠ 0` ([`TauCeti.TypeAHeckeAlgebra.isSemisimpleRing_typeAHeckeAlgebra_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/Criterion.html#TauCeti.TypeAHeckeAlgebra.isSemisimpleRing_typeAHeckeAlgebra_iff)).
- **The semisimple quotient at every parameter** — over a field, `Hₙ(q)` modulo its Jacobson radical is a product of matrix algebras, one for each partition whose Specht form is nonzero ([`TauCeti.TypeAHeckeAlgebra.nonempty_quotient_jacobson_algEquiv_pi_matrix`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Radical.html#TauCeti.TypeAHeckeAlgebra.nonempty_quotient_jacobson_algEquiv_pi_matrix)).
- **Ocneanu's theorem** — for every parameter `z` there is exactly one normalized Markov trace on the infinite type-A Hecke algebra ([`TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace.html#TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace)).
- **The HOMFLY comparison** — when `q − q⁻¹` is a unit, the braid invariant of every normalized Hecke Markov trace is a specialization of the reduced HOMFLY polynomial ([`TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Hecke/Homfly.html#TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace)).
- **Wenzl's classification at real parameters, away from Q = 1** — a positive Ocneanu trace at real nonzero q [has its parameter in Wenzl's set](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace/Symmetrizer.html#TauCeti.InfiniteTypeAHeckeAlgebra.exists_mem_positiveMarkovSet_of_ocneanuTrace_nonneg). Conversely, for `Q ≠ 1` the trace is positive at the [discrete points `a_d(Q)`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/Positive.html#TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace_star_mul_self_nonneg_of_wenzlParam) and on Wenzl's interval, for [`Q < 1`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/Interval.html#TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace_star_mul_self_nonneg_of_lt_one) and [`Q > 1`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/Interval.html#TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace_star_mul_self_nonneg_of_one_lt). The two directions are separate theorems. Neither the single equivalence nor sufficiency at `Q = 1` is established here.

### Notable definitions and infrastructure

- **Murphy's cellular basis** ([`TauCeti.TypeAHeckeAlgebra.murphyCellularBasis`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Cellular.html#TauCeti.TypeAHeckeAlgebra.murphyCellularBasis)) fixes the Specht modules as cell modules over every commutative ring. There the Jucys–Murphy element `L_i` has [characteristic polynomial `∏_t (X − [c_t(i)]_Q)`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/JucysMurphy.html#TauCeti.TypeAHeckeAlgebra.charpoly_cellRep_murphyCellularBasis_additiveJucysMurphy) at every unit parameter.
- **Ram's deformed power sums** ([`TauCeti.ramPsum`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/PowerSum/Ram.html#TauCeti.ramPsum)) are the symmetric functions on the right side of Ram's formula. They come with their generating function, and on positive letters they are the [atomic traces of cycle words](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/CycleBlock.html#TauCeti.TypeAHeckeAlgebra.atomicTrace_cycleWord_eq_aeval_ramPsum).
- **Continuous Young projectors** ([`TauCeti.TypeAHeckeAlgebra.regularYoungProjector`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Regular/Projector.html#TauCeti.TypeAHeckeAlgebra.regularYoungProjector)) are central orthogonal projections on the fixed regular carrier. Their continuity through `Q = 1` is what the rank argument of §1.10 needs.

### Roadmap coverage

- **Layer 1 is partial.**
  - §§1.2–1.6 and §1.8 are done. The `q = ±1` comparisons of §1.2 assume `n!` is nonzero. It is not established here that their target is the very Specht module of SchurWeyl Layer 3.
  - §1.7 has its symmetric functions `q_m`, but not the formula.
  - §1.9 is done on the regular carrier. Still missing are the projection `B_ν` on the shuffle carrier, with its rank constancy, and the `Q = 1` sign change of masks.
  - §1.10 is untouched.
- **Layer 2 is done.**
- **Layer 3 is partial.** Done:
  - the involutions and the Jones quotient;
  - Wenzl's projection and the `a_d` values;
  - the hyperbolic identities;
  - the collapsing regimes and `τ = 0`;
  - both halves of §3.6 for `Q ≠ 1`, with necessity also at `Q = 1`;
  - §3.10's ℓ² R-matrix;
  - the generator-level Jimbo comparison of §3.11.

  §3.13 is proved only for cycle words on finite positive alphabets. Missing:
  - §3.6's single equivalence and its `Q = 1` sufficiency;
  - all of §3.7;
  - the GNS carriers of §3.12;
  - the countable models of §3.14;
  - the universal C⋆-algebras.
- **Layer 4 is untouched.**

## The frontier

- **Ram's formula (§1.7).** What remains is `χ^λ(ζ_μ) = ⟨q_μ, s_λ⟩` on a generic semisimple fibre. It needs the Hall form and the power-sum presentation from SchurWeyl §§7.5–7.6.
- **Shuffle projections and the Pieri rule (§§1.9–1.10).** What remains is to show three things on `Sh_k(H_l^reg)`: `B_ν = 1 ⊗ right(e_t)` commutes with every generator, `z_Λ B_ν` has constant rank in Q, and the `Q = 1` mask signs give symmetric-group induction. The rank at `Q = 1` then comes from SchurWeyl §7.6.
- **Completing Wenzl's classification (§§3.6, 3.13, 3.14).** The two directions should become one equivalence. Also missing are the regular trace of `S_∞` at `Q = 1`, the row and column support restrictions, and the cycle-trace generating identity with residual mass. The countable atomic models on [ℓ² of words](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/SignedCheckedR/L2.html#TauCeti.l2SignedCheckedR) that Layer 4 needs are also missing.
- **Positive Markov traces at unit-circle parameters (§3.7).** The alcove path algebra, its positivity and necessity have not started.
- **Finishing the balanced regimes (§3.9).** The universal C⋆-algebras still need to be identified with `C({0,1}^ℕ)` and ℂ². The exclusion for τ in `(1/4, 1)` also needs §3.7.
