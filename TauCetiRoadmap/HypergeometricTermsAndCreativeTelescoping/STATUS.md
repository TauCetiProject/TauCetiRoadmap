<!--tauceti-status:v1 {"roadmap":"HypergeometricTermsAndCreativeTelescoping","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.4: the first-order recurrence operator and the bound and formula for the dimension of its kernel","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"soundness (IsGosperForm.sub_eq), Gosper's theorem (IsGosperForm.isGosperSummable_iff) and the decision theorem","state":"partial"},{"id":"Layer 4","remaining":"shift quotients, bivariate hypergeometric terms and compatibility (4.2); proper hypergeometric data and shift ratios (4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"done"}],"readme_sha":"adbf437cbc3ffa2a7ca7d9b581e2c508a40c259bb0f729ed68f4c24e2b1963ec","roadmap":"HypergeometricTermsAndCreativeTelescoping","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: HypergeometricTermsAndCreativeTelescoping

This file documents the status of the HypergeometricTermsAndCreativeTelescoping roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are done: Gosper–Petkovšek forms (Layer 2) and Wilf–Zeilberger pairs (Layer 6). Three are partial. Hypergeometric terms (Layer 1) lack only first-order recurrence spaces. Gosper's algorithm (Layer 3) lacks its main theorem. The bivariate layer (Layer 4) has its rational functions and factorial ratios but not shift quotients or proper terms. Sister Celine's and Zeilberger's theorems (Layer 5) have not begun.

### Named results

- **The Wilf–Zeilberger certification theorem** — for a WZ pair `(F, G)` with `G(n, k) → 0` as `k → ±∞` and `F(n, ·)` summable, `∑ₖ F(n, k) = ∑ₖ F(0, k)`. It also has symmetric and one-sided forms and comes with the companion identity ([`IsWZPair.tsum_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/WilfZeilberger.html#TauCeti.IsWZPair.tsum_eq)).
- **Existence and uniqueness of the Gosper–Petkovšek form** — every `q/p` with `p ≠ 0` is `(a/b) · c(X + 1)/c` with `a` shift-coprime to `b`, and in characteristic zero this form is unique, with a least denominator (Petkovšek–Wilf–Zeilberger, Theorem 5.3.1 and Corollaries 5.3.1–5.3.2; [`exists_isGosperPetkovsekForm`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Gosper/Form.html#TauCeti.exists_isGosperPetkovsekForm), [`IsGosperPetkovsekForm.unique`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Gosper/Form.html#TauCeti.IsGosperPetkovsekForm.unique)).
- **Rational solutions of Gosper's equation are polynomials** — when `a` and `b` are shift-coprime, a reduced rational solution of `a·x(X + 1) − b(X − 1)·x = c` has constant denominator (Petkovšek–Wilf–Zeilberger, Theorem 5.2.1; [`natDegree_eq_zero_of_gosper_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Gosper/Equation.html#Polynomial.natDegree_eq_zero_of_gosper_eq)).
- **Gosper's degree bound** — in characteristic zero, every polynomial solution has degree at most `max(deg c + 1, d₀)`, which turns the search into a finite linear system ([`natDegree_le_gosperDegreeBound`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Gosper/Equation.html#Polynomial.natDegree_le_gosperDegreeBound)).
- **The similarity criterion** — in characteristic zero, the sum of two eventually nonzero hypergeometric terms is hypergeometric exactly when one is a rational multiple of the other (Kauers–Paule, p. 93; [`isHypergeometricTerm_add_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/HypergeometricTerm/Basic.html#TauCeti.IsHypergeometricTerm.isHypergeometricTerm_add_iff)).

### Notable definitions and infrastructure

- **Hypergeometric terms** — sequences with `p(k) t(k + 1) = q(k) t(k)` for some `p ≠ 0`. They come with the zero/nonzero dichotomy, closure under products, reciprocals and dilations, and the standard terms. Every statement about Gosper-summability is phrased through this definition ([`IsHypergeometricTerm`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/HypergeometricTerm/Basic.html#TauCeti.IsHypergeometricTerm)).
- **Gosper-summable terms** — sequences that are forward differences of hypergeometric terms. They are shown to be hypergeometric, and the antidifference is a rational multiple of the summand, which is the first half of Gosper's reduction ([`IsGosperSummable`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/HypergeometricTerm/GosperSummable.html#TauCeti.IsGosperSummable)).
- **Rational functions of two variables** — the fraction field of `K[n, k]` with its shift automorphisms. Rational functions invariant under `k ↦ k + 1` are identified as functions of `n` alone, which is where shift quotients and proper terms will live ([`RatFunc₂`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RatFunc/BivariateShift.html#TauCeti.RatFunc₂)).

### Roadmap coverage

Layers 2 and 6 are done. Layer 2's second coefficient of a shift is [`Polynomial.nextCoeff_taylor`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Taylor.html#Polynomial.nextCoeff_taylor). Layer 1 is done through 1.3, but 1.4 (the first-order recurrence operator and the dimension of its kernel) is absent. Layer 3 has 3.1–3.3 and the degree analysis of 3.5, including both leading-term cases, the bound and the kernel of Gosper's operator. The soundness statement, Gosper's theorem (3.4) and the decision theorem (3.5) are absent. Layer 4 has 4.1 in full and the factorial ratios of 4.3. Shift quotients, bivariate hypergeometric terms and compatibility (4.2), and the proper-term data with shift ratios (4.3), are absent. Layer 5 is untouched: searches for annihilators, telescopers and Sister Celine's theorem found nothing.

## The frontier

- **Gosper's theorem and the decision theorem (3.4–3.5)**: what remains is soundness (`IsGosperForm.sub_eq`), the equivalence of Gosper-summability with solvability of Gosper's equation (`IsGosperForm.isGosperSummable_iff`), and its bounded-degree form. Every ingredient it uses has landed.
- **First-order recurrences (1.4)**: the recurrence operator `firstOrderRecurrenceMap`, the kernel bound `s + 1`, and its attainment when `q` vanishes at the natural roots of `p`. It needs nothing beyond Layer 1.
- **Shift quotients (4.2)**: `HasShiftQuotients`, bivariate hypergeometric terms and the compatibility identity remain, built on the `RatFunc₂` shifts already present.
- **Proper hypergeometric terms (4.3)**: the data, their linear forms and the shift ratios with their cocycle identity remain. Factorial ratios are already in place, and this target needs 4.2.
- **Sister Celine's and Zeilberger's theorems (Layer 5)**: nothing has landed. This layer is blocked on 4.2–4.3. Once it lands, the README's remark that turns a first-order telescoper into a WZ pair can be made precise.
