<!--tauceti-status:v1 {"roadmap":"TypeAHeckeAlgebras","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Ram's formula (§1.7), continuous Young projectors (§1.9) and the positive-real Pieri rule (§1.10)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"positivity on Wenzl's interval via countable atomic models (§§3.6, 3.14), the unit-circle classification (§3.7), GNS carriers, universal C*-algebras","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"b85bb9df599390c3e69ea43f82c7142cda55f58584e87ba94212c9816d81a03c","roadmap":"TypeAHeckeAlgebras","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: TypeAHeckeAlgebras

This file documents the status of the TypeAHeckeAlgebras roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is complete. Layer 1's module theory is in place over fields and at roots of unity, including the classification of simple modules and the `q = ±1` comparison with the symmetric group. What Layer 1 still lacks is Ram's formula, the continuous Young projectors and the Pieri rule. Layer 3 has the necessity half of Wenzl's real-parameter classification and the ℓ² R-matrix, but neither positivity classification is complete. Layer 4 has not begun.

### Named results

- **The semisimplicity criterion** — over a field, the finite Hecke algebra is semisimple exactly when `[1]_Q ⋯ [n]_Q ≠ 0` ([`TauCeti.TypeAHeckeAlgebra.isSemisimpleRing_typeAHeckeAlgebra_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/Criterion.html#TauCeti.TypeAHeckeAlgebra.isSemisimpleRing_typeAHeckeAlgebra_iff)). In that case every simple module is [the path ideal of exactly one shape](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/Classification.html#TauCeti.TypeAHeckeAlgebra.existsUnique_nonempty_linearEquiv_span_singleton_seminormalPathIdempotent).
- **The semisimple quotient at every parameter** — over a field, `Hₙ(q)` modulo its Jacobson radical is a product of matrix algebras, one for each partition whose Specht form is nonzero ([`TauCeti.TypeAHeckeAlgebra.nonempty_quotient_jacobson_algEquiv_pi_matrix`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Radical.html#TauCeti.TypeAHeckeAlgebra.nonempty_quotient_jacobson_algEquiv_pi_matrix)).
- **Ocneanu's theorem** — for every parameter `z` there is exactly one normalized Markov trace on the infinite type-A Hecke algebra ([`TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace.html#TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace)).
- **The HOMFLY comparison** — when `q − q⁻¹` is a unit, the braid invariant of every normalized Hecke Markov trace is a specialization of the reduced HOMFLY polynomial ([`TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Hecke/Homfly.html#TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace)).
- **Necessity in Wenzl's classification** — at real nonzero q, a positive Ocneanu trace has its parameter in [Wenzl's set](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/WenzlParam/Basic.html#TauCeti.positiveMarkovSet), which is the closed interval together with the discrete `a_d(Q)` ([`TauCeti.InfiniteTypeAHeckeAlgebra.exists_mem_positiveMarkovSet_of_ocneanuTrace_nonneg`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace/Symmetrizer.html#TauCeti.InfiniteTypeAHeckeAlgebra.exists_mem_positiveMarkovSet_of_ocneanuTrace_nonneg)). According to its docstring, this also covers `Q = 1`.

### Notable definitions and infrastructure

- **Murphy's cellular basis** ([`TauCeti.TypeAHeckeAlgebra.murphyCellularBasis`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Cellular.html#TauCeti.TypeAHeckeAlgebra.murphyCellularBasis)) fixes the Specht modules as cell modules over every commutative ring. These modules are now identified with the seminormal modules, the polytabloid modules and the path ideals, and at `q = ±1` with the symmetric group's Specht modules.
- **Atomic traces** ([`TauCeti.TypeAHeckeAlgebra.atomicTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/Basic.html#TauCeti.TypeAHeckeAlgebra.atomicTrace)) realize the Ocneanu trace on finite alphabets and supply every positivity proof so far.
- **The ℓ² signed checked R-matrix** ([`TauCeti.l2SignedCheckedR`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/SignedCheckedR/L2.html#TauCeti.l2SignedCheckedR)) is a bounded self-adjoint operator for a real parameter. It gives a [star representation](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/L2.html#TauCeti.TypeAHeckeAlgebra.l2SignedChecked_star) of the Hecke algebra on a Hilbert space, which is the carrier the countable atomic models need.

### Roadmap coverage

- **Layer 1 is partial.** §§1.2–1.6 and §1.8 are done. This includes the [q = 1](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/GroupAlgebra.html#TauCeti.TypeAHeckeAlgebra.exists_linearEquiv_cellModule_murphyCellularBasis_spechtModule) and [q = −1](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/GroupAlgebra.html#TauCeti.TypeAHeckeAlgebra.exists_linearEquiv_cellModule_murphyCellularBasis_neg_one_spechtModule_conjugate) comparisons of §1.2, which assume `n!` is nonzero. It is not established here that the target is the very Specht module of SchurWeyl Layer 3. Murphy's cells are ordered lexicographically, which refines dominance. Missing are Ram's formula (§1.7), the continuous Young projectors (§1.9) and the Pieri rule (§1.10).
- **Layer 2 is done.**
- **Layer 3 is partial.** Done:
  - the involutions and the Jones quotient;
  - Wenzl's projection and the `a_d` values;
  - the hyperbolic identities;
  - the collapsing regimes and `τ = 0`;
  - positivity at the discrete Wenzl points;
  - the necessity half of §3.6;
  - §3.10's ℓ² R-matrix, on ℓ² of words;
  - the generator-level Jimbo comparison of §3.11.

  Missing:
  - positivity on the closed interval and the countable atomic models of §3.14;
  - all of §3.7;
  - the GNS carriers;
  - the universal C⋆-algebras.
- **Layer 4 is untouched.**

## The frontier

- **Sufficiency on Wenzl's interval (§§3.6, 3.14).** Necessity and the discrete points are done. What remains is positivity for η in the closed interval, from countable atomic models on ℓ². The ℓ² operators now exist, and that would complete the real-parameter classification.
- **Ram's formula (§1.7).** The q-Frobenius formula `χ^λ(ζ_μ) = ⟨q_μ, s_λ⟩` on the cocenter basis has not started.
- **Continuous Young projectors and the Pieri rule (§§1.9–1.10).** The path idempotents and the rank-constancy lemma for continuous idempotent families are available. What remains is the continuity of the path projectors in Q through `Q = 1` and the rank computation at `Q = 1`, which needs SchurWeyl §7.6.
- **Positive Markov traces at unit-circle parameters (§3.7).** The values of `a_d` at roots of unity and the semisimple quotient are available. The alcove path algebra, its positivity, and necessity have not started.
- **Finishing the balanced regimes.** The universal C⋆-algebras still need to be identified with `C({0,1}^ℕ)` and ℂ². The exclusion for τ in `(1/4, 1)` waits on §§3.6–3.7.
