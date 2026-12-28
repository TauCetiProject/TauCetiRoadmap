<!--tauceti-status:v1 {"roadmap":"WeightedResolutionCharacteristicZero","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"only ring-level derivative-ideal facts exist; scheme-level 1.1–1.2, maximal contact, coefficient ideals, homogeneity and formal decomposition remain","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"378e7d46b111042d9f1263de07dae976ab94a932332b74791b109f8ada10f8c3","roadmap":"WeightedResolutionCharacteristicZero","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: WeightedResolutionCharacteristicZero

This file documents the status of the WeightedResolutionCharacteristicZero roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the ordered set of values of the invariant and its well-ordering in bounded dimension, is done. Layer 1 is partial only in the sense that its derivative-ideal calculus exists at the level of rings: nothing on smooth schemes, no maximal contact and no coefficient ideals. Layers 2 to 6 (admissible centres, the invariant at a point, the maximal centre, the drop of the invariant and resolution) have not begun.

### Named results

- **Well-ordering of the values of the invariant** — `Γ_n ∪ {(0), ()}` is well-ordered for the invariant order, which is what makes the weighted algorithm terminate ([`isWF_valueSet_union`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeightedResolution/ValueSet.html#TauCeti.WeightedResolution.isWF_valueSet_union); Abramovich–Temkin–Włodarczyk, Theorem 1.2.2).
- **The closed form of the value sets** — a sequence lies in `Γ_n` exactly when it has between one and `n` entries and its orders `b₁ = a₁`, `bᵢ = aᵢ·∏_{j<i}(bⱼ − 1)!` are positive integers ([`mem_valueSet_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeightedResolution/ValueSet.html#TauCeti.WeightedResolution.mem_valueSet_iff)).
- **Passing to the orders is an order isomorphism** — it preserves and reflects the invariant order ([`denormalize_lt_denormalize_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeightedResolution/ValueSet.html#TauCeti.WeightedResolution.Invariant.denormalize_lt_denormalize_iff)) and carries `Γ_n` onto the sequences of positive integers of length between one and `n` ([`image_denormalize_valueSet`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeightedResolution/ValueSet.html#TauCeti.WeightedResolution.image_denormalize_valueSet)).
- **The recursive description of the value sets** — `Γ_{n+1}` consists of the `(b)` with `b` a positive integer and the `(b, t/(b − 1)!)` with `t ∈ Γ_n` ([`valueSet_succ`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeightedResolution/ValueSet.html#TauCeti.WeightedResolution.valueSet_succ)).
- **The order drops by exactly one under derivatives** — over a field of characteristic zero, at a regular prime, the derivative ideal has order one less than the ideal. This is the ring-level form of the order item in 1.2 ([`Ideal.orderAt_derivativeIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/Order/Basic.html#Ideal.orderAt_derivativeIdeal)).

### Notable definitions and infrastructure

- **The invariant order** — finite sequences of rationals in which a proper initial segment counts as larger, with the empty sequence (the zero ideal) on top and strictly monotone rescaling by positive rationals. All later comparisons of invariants live here ([`Invariant`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeightedResolution/Invariant.html#TauCeti.WeightedResolution.Invariant)).
- **The value sets `Γ_n`** — the possible values of the invariant in dimension `n`, defined by the recursion of 0.2 ([`valueSet`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeightedResolution/ValueSet.html#TauCeti.WeightedResolution.valueSet)).
- **The Kleene–Brouwer sort key on lists** — append `⊤` and compare lexicographically, with a criterion for well-foundedness that works one entry at a time. This general device carries the well-ordering proof ([`List.kbKey`](https://taucetiproject.org/docs/TauCeti/Data/List/KleeneBrouwerKey.html#List.kbKey)).

### Roadmap coverage

Layer 0 is done: every item of 0.1 and 0.2 is proved, including the least and largest elements of `Γ̄_n` and the monotonicity `Γ_n ⊆ Γ_{n+1}`. Layer 1 is partial. Tau Ceti has, for ideals of a `k`-algebra, the derivative ideal with its behaviour on sums, the Leibniz inclusion for products, compatibility with localization, and the drop of the order by exactly one at a regular prime. Nothing yet does any of this on a smooth `k`-scheme at arbitrary points, and maximal contact (1.3), the coefficient algebras and ideals (1.4), homogeneity (1.5) and formal decomposition (1.6) are absent. Layers 2 through 6 are untouched: the tree holds no centres at a point, no admissibility, no invariant of an ideal at a point, no maximal admissible centre and nothing on the weighted blow-up.

## The frontier

- **Layer 1.1–1.2 on smooth schemes** — regular parameters with dual derivations at an arbitrary point, and the scheme-level derivative ideal, with the order dropping by one at every point, upper semicontinuity of the order, smooth pullback and the completion statement. The ring-level calculus above is the natural starting point.
- **Maximal contact and coefficient ideals (1.3–1.4)** — the existence of maximal contact elements, the invariance of MC-invariant ideals under coordinate changes, and the coefficient algebras `G(I, a)`. These feed the definition of the invariant in 3.1.
- **Centres at a point and the monomial test (2.1)** — these need WeightedBlowUps' centres and valuative `ℚ`-ideals, of which the tree index shows nothing yet.
- **The invariant and centre of an ideal at a point (3.1)** — the next acceptance-test targets after `isWF_valueSet`: smooth invariance, semicontinuity and unique admissibility in `Suggested.lean`. They depend on Layers 1 and 2.
- **Layers 4.2–6 on Deligne–Mumford stacks** — these are blocked on the stacks of SchemeAndStackFoundations and StackPointsAndResidualGerbes as well as on the earlier layers.
