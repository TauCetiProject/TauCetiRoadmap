<!--tauceti-status:v1 {"roadmap":"EulerianPosetsAndCdIndex","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: prove the flag f-vector α(S) vanishes when S contains a grade larger than the rank n","state":"partial"},{"id":"Layer 2","remaining":"define Eulerian posets; reciprocity 2.1 is next, with subposet Möbius functions 2.5 independent of it","state":"untouched"},{"id":"Layer 3","remaining":"define the ab-index and prove existence of the cd-index (3.1)","state":"untouched"}],"readme_sha":"7762ce269bc4f5d821bfa50555e7d9533fc4255d4f05580ae6978631eea3c0bd","roadmap":"EulerianPosetsAndCdIndex","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: EulerianPosetsAndCdIndex

This file documents the status of the EulerianPosetsAndCdIndex roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly done. The zeta polynomial and its values at the positive and negative integers are proved, and the flag f- and h-vectors are defined. The one 1.2 lemma not in the tree is the vanishing of `α(S)` above the rank. Layer 2 (Eulerian posets) and Layer 3 (the cd-index) have not begun.

### Named results

- **Values of the zeta polynomial at the naturals** — for `a, b` in a finite poset, `Z(a, b; m)` is the number of `m`-step multichains from `a` to `b`, which is `ζ^m(a, b)` ([`TauCeti.eval_natCast_zetaPoly_eq_numMultichains`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/ZetaPolynomial.html#TauCeti.eval_natCast_zetaPoly_eq_numMultichains), [`TauCeti.eval_natCast_zetaPoly`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/ZetaPolynomial.html#TauCeti.eval_natCast_zetaPoly)).
- **Values of the zeta polynomial at the negative integers** — `Z(a, b; −m) = μ^m(a, b)`. This is the input to zeta polynomial reciprocity ([`TauCeti.eval_neg_natCast_zetaPoly`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/ZetaPolynomial.html#TauCeti.eval_neg_natCast_zetaPoly)).
- **Philip Hall's theorem** — `μ(a, b)` is the alternating sum `∑ (−1)^(#C − 1)` over chains `C` from `a` to `b`. Sections 2.3 and 2.5 are routed through this ([`TauCeti.altChains_eq_mu`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/MobiusChains.html#TauCeti.altChains_eq_mu)).
- **The top Möbius value as a flag h-vector entry** — in a finite bounded graded poset of rank `n`, `(−1)^n μ(0̂, 1̂) = β({1, …, n − 1})` ([`TauCeti.neg_one_pow_mul_mu_eq_flagH_Ioo`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/MobiusChains.html#TauCeti.neg_one_pow_mul_mu_eq_flagH_Ioo)).

### Notable definitions and infrastructure

- **The zeta polynomial** [`TauCeti.zetaPoly`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/ZetaPolynomial.html#TauCeti.zetaPoly), `∑ c_k(a, b) (x choose k)` over chains of length `k`. For bounded `P` and the pair `0̂, 1̂` it is Stanley's `Z(P, x)`, the object of 2.1 and 2.2. The proof uses chain counts via powers of `ζ − 1` ([`IncidenceAlgebra.zeta_sub_one_pow_apply`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/ZetaPolynomial.html#IncidenceAlgebra.zeta_sub_one_pow_apply)), which also serve for anything that sums over chains.
- **Flag f- and h-vectors** [`TauCeti.flagF`](https://taucetiproject.org/docs/TauCeti/Order/Grade/FlagVector.html#TauCeti.flagF) and [`TauCeti.flagH`](https://taucetiproject.org/docs/TauCeti/Order/Grade/FlagVector.html#TauCeti.flagH), with `α(∅) = β(∅) = 1` and an inversion lemma recovering `β` from any decomposition of `α`. They are the coefficients of the future ab-index.
- **The free-monoid basis of the free algebra** — [`TauCeti.basisFreeMonoid_apply`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/FreeAlgebra.html#TauCeti.basisFreeMonoid_apply) is in the tree. The README lists it as a prerequisite for cd-index uniqueness and the complementation symmetry.

### Roadmap coverage

Layer 1 is partial. 1.1 is done, Hall's theorem included. In 1.2 the definitions and the empty-set values are present. Searching the tree turned up no lemma saying `α(S) = 0` when `S` contains a grade larger than `n`. Layers 2 and 3 are untouched. The tree has no definition of an Eulerian poset, and none of reciprocity, Dehn–Sommerville, subposet Möbius functions (EC1 Lemmas 3.16.3–3.16.4), simplicial posets, the toric h-vector, the ab-index or the cd-index. Some Möbius-function infrastructure exists elsewhere in the incidence-algebra library: boolean and distributive lattices, and invariance under order isomorphisms of intervals.

## The frontier

- **Flag f-vector beyond the rank** — prove `α(S) = 0` when `S` has an element larger than `n`, the last item of 1.2.
- **Eulerian posets and zeta polynomial reciprocity (2.1)** — define the Eulerian condition and prove `Z(P, −x) = (−1)^n Z(P, x)`. Both evaluation theorems are now available. The rest is the product expansion of `μ^m(0̂, 1̂)` over multichains and Mathlib's `Polynomial.eq_of_infinite_eval_eq`.
- **Möbius functions of subposets (2.5)** — EC1 Lemmas 3.16.3–3.16.4. These need only Hall's theorem and no Eulerian hypothesis, so this work can run in parallel with 2.1. The complementation theorem 2.3 is built on it.
- **Multichains in boolean algebras** — `ζ^m(∅, [d]) = m^d`, that is `Z(B_d, m) = m^d`. Both Dehn–Sommerville (2.2) and the simplicial-poset count (2.6) need it, and the tree has no such statement.
- **The ab-index and existence of the cd-index (3.1)** — not begun. The flag h-vector and the free-monoid basis are in place, but there is no ab-index definition yet.
