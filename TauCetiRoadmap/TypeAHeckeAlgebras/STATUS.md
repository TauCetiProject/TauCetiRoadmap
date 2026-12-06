<!--tauceti-status:v1 {"roadmap":"TypeAHeckeAlgebras","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Murphy's basis as a cellular basis with Specht cell modules, roots of unity (§1.4), Ram's formula, continuous Young projectors and the Pieri rule","state":"partial"},{"id":"Layer 2","remaining":"the sign rule of §2.3 for the other choice of square root is not established","state":"partial"},{"id":"Layer 3","remaining":"GNS carriers, positivity classifications at real and unit-circle parameters, universal C*-algebras of the balanced regimes, l2 R-matrix, countable atomic models","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"b85bb9df599390c3e69ea43f82c7142cda55f58584e87ba94212c9816d81a03c","roadmap":"TypeAHeckeAlgebras","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: TypeAHeckeAlgebras

This file documents the status of the TypeAHeckeAlgebras roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic core and the split-semisimple representation theory are in place. Layer 2 is complete apart from one sign rule. Layer 1 lacks roots of unity, Ram's formula and the continuous Young projectors. Layer 3 has its parameter computations but no positivity classification. Layer 4 has not begun.

### Named results

- **The semisimplicity criterion** — over a field, the finite Hecke algebra is semisimple exactly when `[1]_Q ⋯ [n]_Q ≠ 0` ([`TauCeti.TypeAHeckeAlgebra.isSemisimpleRing_typeAHeckeAlgebra_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/Criterion.html#TauCeti.TypeAHeckeAlgebra.isSemisimpleRing_typeAHeckeAlgebra_iff)). It is then a [product of matrix algebras](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/Split.html#TauCeti.TypeAHeckeAlgebra.nonempty_algEquiv_pi_matrix_of_prod_ne_zero) of sizes `f^λ`, one for each partition λ of n.
- **Murphy's basis** — over every commutative ring and at every unit parameter, the elements `m_st` for pairs of standard tableaux of a common shape form a basis of `Hₙ(q)` ([`TauCeti.TypeAHeckeAlgebra.murphyBasis`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Young/Murphy/Basis.html#TauCeti.TypeAHeckeAlgebra.murphyBasis)).
- **Ocneanu's theorem** — for every parameter `z` there is exactly one normalized Markov trace on the infinite type-A Hecke algebra ([`TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/OcneanuTrace.html#TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace)).
- **The cycle-block cocenter basis** — over an infinite integral domain with nonzero quantum factorial, the classes of the `ζ_λ` form a basis of `Hₙ/[Hₙ, Hₙ]`, now including `Q = 1` in characteristic zero ([`TauCeti.InfiniteTypeAHeckeAlgebra.cycleBlockCocenterBasis`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Cocenter/Basis.html#TauCeti.InfiniteTypeAHeckeAlgebra.cycleBlockCocenterBasis)).
- **The HOMFLY comparison** — when `q − q⁻¹` is a unit, the braid invariant of every normalized Hecke Markov trace is a specialization of the reduced HOMFLY polynomial ([`TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Hecke/Homfly.html#TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_heckeTrace_of_isMarkovTrace)). Turaev's weighted Jimbo trace is a [power of the quantum dimension times the Ocneanu trace](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Jimbo/Trace.html#TauCeti.KnotTheory.jimboWeightedTrace_eq_pow_mul_ocneanuTrace_braidHom).

### Notable definitions and infrastructure

- **Hoefsmit's seminormal representation** ([`TauCeti.TypeAHeckeAlgebra.seminormalRep`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal.html#TauCeti.TypeAHeckeAlgebra.seminormalRep)) acts on functions on standard tableaux. It carries the split decomposition, [absolute irreducibility](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/Irreducible.html#TauCeti.TypeAHeckeAlgebra.seminormalRep_surjective), [branching](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Seminormal/Branching.html#TauCeti.TypeAHeckeAlgebra.seminormalRep_cast_strandIncl_cornerFunEquiv) and the path idempotents that §1.9 will need.
- **The regular Laurent extension of the braid trace** ([`TauCeti.MarkovBraid.heckeRegularExtension`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Hecke/Regular.html#TauCeti.MarkovBraid.heckeRegularExtension)) is the unique Laurent polynomial extending the generic normalized trace across `l = ±1`, so the invariant can be specialized where a denominator vanishes.
- **Atomic traces** ([`TauCeti.TypeAHeckeAlgebra.atomicTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/Basic.html#TauCeti.TypeAHeckeAlgebra.atomicTrace)) realize the Ocneanu trace on finite alphabets. With nonnegative weights they give [positive Ocneanu traces](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/AtomicModel/Positive.html#TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace_star_mul_self_nonneg_of_atomic).

### Roadmap coverage

**Layer 1 is partial.** Proved:
- the semisimplicity criterion and split decomposition of §1.2, Murphy's basis, and the submodule theorem for polytabloid Specht modules;
- branching and one-box induction (§1.3) in the seminormal model;
- the cocenter basis (§1.5);
- the Jucys-Murphy eigenvalues and path idempotents (§1.6);
- the shuffle module's coset isomorphism with the induced module (§1.8).

Mathas's Gram determinant formula exists for abstract cellular bases. The evidence here does not show Murphy's basis registered as a cellular basis, or Specht modules realized as its cell modules. Missing are roots of unity (§1.4), Ram's formula (§1.7), and the continuous Young projectors and Pieri rule (§§1.9–1.10).

**Layer 2 is partial, and nearly done.** Proved: the reverse radical inclusion of §2.2, the quadratic coefficient extension and regular Laurent extension of §2.3, the Jimbo comparison of §2.4 and the hyperbolic specialization of §2.5. Not established here is §2.3's sign rule: how the invariant changes when the other square root is chosen.

**Layer 3 is partial.** Proved:
- the involutions and the Jones quotient;
- Wenzl's projection isomorphism, `η_W = 1 − η` and the values of `a_d` (§3.5);
- the hyperbolic parameter identities of §3.8;
- the collapse at τ outside `[0, 1)` and the unique Bernoulli Markov state at `τ = 0` (§3.9);
- positivity of finite atomic models.

Missing are GNS carriers, the classifications of §§3.6–3.7, the universal C⋆-algebras, the ℓ² R-matrix and countable atomic models.

**Layer 4 is untouched.**

## The frontier

- **Murphy's basis as a cellular structure** — the basis and its triangular multiplication exist, and so do the abstract Gram determinant formula and the polytabloid Specht modules. What remains is registering Murphy's basis as a cellular basis and identifying its cell modules with the Specht and seminormal modules. §1.4's roots-of-unity theory waits on this.
- **Ram's formula** — the q-Frobenius formula `χ^λ(ζ_μ) = ⟨q_μ, s_λ⟩` on the cocenter basis has not started. Layer 3's Schur weights consume it.
- **Positive Markov traces (Wenzl)** — the `a_d` values and positivity of atomic models are ready. The GNS carriers and the "only if" directions at real and unit-circle parameters have not started.
- **Finishing the balanced regimes** — what remains is identifying the universal C⋆-algebras with `C({0,1}^ℕ)` and ℂ². The exclusion for τ in `(1/4, 1)` waits on §§3.6–3.7.
- **Continuous Young projectors and the Pieri rule** — path idempotents, the shuffle coset isomorphism and an ℓ² shuffle carrier exist. The continuity in Q through `Q = 1` and the rank argument of §1.10 remain.
