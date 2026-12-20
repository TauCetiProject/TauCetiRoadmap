<!--tauceti-status:v1 {"roadmap":"HypergeometricTermsAndCreativeTelescoping","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"done"}],"readme_sha":"adbf437cbc3ffa2a7ca7d9b581e2c508a40c259bb0f729ed68f4c24e2b1963ec","roadmap":"HypergeometricTermsAndCreativeTelescoping","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: HypergeometricTermsAndCreativeTelescoping

This file documents the status of the HypergeometricTermsAndCreativeTelescoping roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 6, the theory of Wilf–Zeilberger pairs, is done. It includes the certification theorem in its symmetric, unconditional and one-sided forms, and the companion identity. Layers 1–5 have not begun. Nothing in the tree defines hypergeometric terms, Gosper forms, bivariate rational functions or proper hypergeometric data, and none of Gosper's, Sister Celine's or Zeilberger's theorems is there.

### Named results

- **The Wilf–Zeilberger certification theorem, symmetric form**: for a WZ pair `(F, G)` with `G(n, k) → 0` as `k → ±∞`, the limit of the symmetric partial sums `∑_{|k|≤N} F(n, k)` does not depend on `n` ([`IsWZPair.hasSum_symmetricIcc_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/WilfZeilberger.html#TauCeti.IsWZPair.hasSum_symmetricIcc_eq)).
- **The Wilf–Zeilberger certification theorem, unconditional form**: if `F(n, ·)` is summable, the same hypotheses give `∑ₖ F(n, k) = ∑ₖ F(0, k)` ([`IsWZPair.tsum_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/WilfZeilberger.html#TauCeti.IsWZPair.tsum_eq)).
- **The one-sided certification theorem**: this version is for sums over `k ≥ 0` whose boundary term at `k = 0` does not vanish. It gives `S(n + 1) − S(n) = −G(n, 0)` ([`tendsto_sum_range_sub_of_wz`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/WilfZeilberger.html#TauCeti.tendsto_sum_range_sub_of_wz)).
- **Wilf and Zeilberger's companion identity**: suppose `F(n, k) → f(k)`, the sums `∑ₙ G(n, k)` converge to `g(k)`, and `g(k) → 0` as `k → −∞`. Then `g(k)` is the sum of `f(j) − F(0, j)` over `j < k`. The convergence of `∑ₙ G(n, k)`, which the source leaves implicit, is stated as a hypothesis ([`IsWZPair.tendsto_sum_Ico_companion`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/WilfZeilberger.html#TauCeti.IsWZPair.tendsto_sum_Ico_companion)).

All of these hold in any Hausdorff additive group with continuous subtraction.

### Notable definitions and infrastructure

- **Wilf–Zeilberger pairs**: these are pairs `F, G : ℕ → ℤ → E` with `F(n + 1, k) − F(n, k) = G(n, k + 1) − G(n, k)`. Letting `k` range over `ℤ` makes limits at both ends meaningful. The pairs are closed under pointwise sums, negation and scalar multiples ([`IsWZPair`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/WilfZeilberger.html#TauCeti.IsWZPair)). This is the vocabulary the generalized-hypergeometric roadmap's WZ proofs could use.
- **Telescoping over integer intervals**: this gives `∑_{m≤k<n} (f(k + 1) − f(k)) = f(n) − f(m)` for `m ≤ n` in `ℤ`, with a multiplicative analogue. It is the step behind every form of the certification theorem ([`Finset.sum_Ico_int_sub_of_le`](https://taucetiproject.org/docs/TauCeti/Algebra/BigOperators/Intervals.html#Finset.sum_Ico_int_sub_of_le)).

### Roadmap coverage

Layer 6 is done: the definition with its group structure (6.1), the three certification forms (6.2) and the companion identity (6.3). Its remarks connecting telescopers to WZ pairs depend on Layer 5 and are not targets. Layers 1–5 are untouched. Searches of the tree for hypergeometric terms, Gosper and Gosper–Petkovšek forms, Gosper's operator, `RatFunc₂`, shift quotients, proper hypergeometric data, annihilators and telescopers found nothing.

## The frontier

- **Hypergeometric terms (Layer 1)**: everything remains. That means the definition, its eventual form and the zero/nonzero dichotomy, closure under products, reciprocals and dilations, similarity, the standard terms, and the dimension of first-order recurrence spaces. It needs only Mathlib, and Layer 3 depends on it.
- **Gosper–Petkovšek forms (Layer 2)**: everything remains. That covers the second coefficient of a shifted polynomial, finiteness of bad shifts, and the existence and uniqueness of the Gosper–Petkovšek form. It needs only Mathlib and can proceed in parallel with Layer 1.
- **Rational functions of two variables and proper terms (Layer 4)**: everything remains. That means `RatFunc₂` with its shifts, its `k`-shift invariants, bivariate hypergeometric terms with compatibility, factorial ratios and the shift-ratio cocycle. It needs only Mathlib and opens the route to Layer 5.
- **Gosper's theorem and the decision theorem (Layer 3)**: everything remains. This covers rationality of antidifferences, Gosper's equation having only polynomial solutions, soundness and completeness, the degree bound, and the kernel of Gosper's operator. It is blocked on Layers 1 and 2.
- **Sister Celine's and Zeilberger's theorems (Layer 5)**: everything remains, including the specialization of rational telescoping identities to values and the recurrence for definite sums. It is blocked on Layer 4. Once it lands, the remark of 6.1 turning a first-order telescoper into a WZ pair can be made precise.
