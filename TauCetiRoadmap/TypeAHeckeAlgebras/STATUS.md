<!--tauceti-status:v1 {"roadmap":"TypeAHeckeAlgebras","to_sha":"938c60721c6ee6634b29adb1984d9e623ac4fb29","ts":"2026-12-06T22:09:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Ram's formula (§1.7), continuous Young projectors and the Pieri rule (§§1.9–1.10), and the q = ±1 comparison with SchurWeyl's Specht modules","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"GNS carriers, the positivity classifications of §§3.6–3.7, universal C*-algebras, the l2 R-matrix, countable atomic models for the interval","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"b85bb9df599390c3e69ea43f82c7142cda55f58584e87ba94212c9816d81a03c","roadmap":"TypeAHeckeAlgebras","to_sha":"938c60721c6ee6634b29adb1984d9e623ac4fb29"}-->
# Status: TypeAHeckeAlgebras

This file documents the status of the TypeAHeckeAlgebras roadmap up until `938c607` (2026-12-06T22:09:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is complete. Layer 1's module theory is in place, through Murphy's cellular basis and the semisimple quotient at roots of unity. What Layer 1 still lacks is Ram's formula and the continuous Young projectors. Layer 3 has its parameter computations and positivity at the discrete Wenzl points, but no classification. Layer 4 has not begun.

### Named results

- **The semisimplicity criterion** — over a field, the finite Hecke algebra is semisimple exactly when `[1]_Q ⋯ [n]_Q ≠ 0` ([`TauCeti.TypeAHeckeAlgebra.isSemisimpleRing_typeAHeckeAlgebra_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/Criterion.html#TauCeti.TypeAHeckeAlgebra.isSemisimpleRing_typeAHeckeAlgebra_iff)). Under the same condition, its action on the Specht modules [realizes the Wedderburn decomposition](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Cellular.html#TauCeti.TypeAHeckeAlgebra.cellRepPiAlgHom_murphyCellularBasis_bijective_iff) `∏_λ M_(f^λ)(K)`.
- **The semisimple quotient at every parameter** — over a field, `Hₙ(q)` modulo its Jacobson radical is a product of matrix algebras, one for each partition whose Specht form is nonzero, sized by the dimension of the head `D^λ` ([`TauCeti.TypeAHeckeAlgebra.nonempty_quotient_jacobson_algEquiv_pi_matrix`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Radical.html#TauCeti.TypeAHeckeAlgebra.nonempty_quotient_jacobson_algEquiv_pi_matrix)).
- **Ocneanu's theorem** — for every parameter `z` there is exactly one normalized Markov trace on the infinite type-A Hecke algebra ([`TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace.html#TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace)).
- **The cycle-block cocenter basis** — over an infinite integral domain with nonzero quantum factorial, the classes of the `ζ_λ` form a basis of `Hₙ/[Hₙ, Hₙ]` ([`TauCeti.InfiniteTypeAHeckeAlgebra.cycleBlockCocenterBasis`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Cocenter/Basis.html#TauCeti.InfiniteTypeAHeckeAlgebra.cycleBlockCocenterBasis)).
- **The HOMFLY comparison** — when `q − q⁻¹` is a unit, the braid invariant of every normalized Hecke Markov trace is a specialization of the reduced HOMFLY polynomial ([`TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Hecke/Homfly.html#TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace)).

### Notable definitions and infrastructure

- **Murphy's cellular basis** ([`TauCeti.TypeAHeckeAlgebra.murphyCellularBasis`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Cellular.html#TauCeti.TypeAHeckeAlgebra.murphyCellularBasis)) fixes the Specht modules as cell modules over every commutative ring. As a result, the general cellular theory applies to `Hₙ(q)` at roots of unity, and the modules [specialize along base change](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/BaseChange.html#TauCeti.TypeAHeckeAlgebra.map_baseChange_murphyCellularBasis).
- **Hoefsmit's seminormal representation** ([`TauCeti.TypeAHeckeAlgebra.seminormalRep`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal.html#TauCeti.TypeAHeckeAlgebra.seminormalRep)) carries the split decomposition, branching and the path idempotents. It is now [isomorphic to Murphy's Specht modules](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Seminormal.html#TauCeti.TypeAHeckeAlgebra.exists_linearEquiv_cellModule_murphyCellularBasis_seminormal), so results proved in either model hold in the other.
- **Atomic traces** ([`TauCeti.TypeAHeckeAlgebra.atomicTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/Basic.html#TauCeti.TypeAHeckeAlgebra.atomicTrace)) realize the Ocneanu trace on finite alphabets. On positive letters they are [conjugate to the Jimbo representation](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/Jimbo.html#TauCeti.TypeAHeckeAlgebra.signedChecked_eq_conj_jimbo), and they supply the positivity proofs of Layer 3.

### Roadmap coverage

- **Layer 1 is partial.** Done:
  - §1.2: the criterion, Murphy's cellular basis with the Specht modules as cell modules, their simplicity and dimension `f^λ`, and the Wedderburn decomposition. The cells are ordered lexicographically, which refines the dominance order the roadmap names.
  - §1.3, §§1.5–1.6 and §1.8.
  - §1.4's semisimple quotient.

  Not established here: the comparison with SchurWeyl's Specht modules at `q = ±1`. Missing: Ram's formula (§1.7), and the continuous Young projectors and Pieri rule (§§1.9–1.10).
- **Layer 2 is done.** The [sign rule](https://taucetiproject.org/docs/TauCeti/KnotTheory/Hecke/Trace.html#TauCeti.MarkovBraid.heckeTrace_neg) of §2.3 was its last item.
- **Layer 3 is partial.** Done:
  - the involutions and the Jones quotient;
  - Wenzl's projection and the `a_d` values;
  - the hyperbolic identities;
  - the collapsing regimes and `τ = 0`;
  - positivity of finite atomic models, including [positivity at every discrete Wenzl parameter](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/Positive.html#TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace_star_mul_self_nonneg_of_wenzlParam) for real q;
  - §3.11's Jimbo comparison at the level of generators and the Turaev density.

  Missing: GNS carriers, both classifications of §§3.6–3.7, the universal C⋆-algebras, the ℓ² R-matrix, and countable atomic models for the closed interval.
- **Layer 4 is untouched.**

## The frontier

- **Ram's formula** — the q-Frobenius formula `χ^λ(ζ_μ) = ⟨q_μ, s_λ⟩` on the cocenter basis has not started. Layer 3's Schur weights need it.
- **Positive Markov traces at real parameters (§3.6)** — sufficiency now holds at the discrete points `a_d(Q)`. Still missing are positivity on the closed interval, which needs the countable atomic models of §3.14, and the "only if" direction.
- **Positive Markov traces at unit-circle parameters (§3.7)** — the `a_d` values at roots of unity and the semisimple quotient of §1.4 are both available. The alcove path algebra, its positivity and necessity have not started.
- **Finishing the balanced regimes** — the universal C⋆-algebras still need to be identified with `C({0,1}^ℕ)` and ℂ². The exclusion for τ in `(1/4, 1)` waits on §§3.6–3.7.
- **Continuous Young projectors and the Pieri rule** — the path idempotents and the shuffle coset isomorphism exist. What remains is continuity in Q through `Q = 1` and the rank argument of §1.10.
