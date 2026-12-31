<!--tauceti-status:v1 {"roadmap":"WeightedResolutionCharacteristicZero","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"1.1 at arbitrary points, scheme-level derivative/coefficient ideals, smooth-pullback equality and restriction in 1.4, 1.3 automorphism criterion, 1.5, 1.6","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"378e7d46b111042d9f1263de07dae976ab94a932332b74791b109f8ada10f8c3","roadmap":"WeightedResolutionCharacteristicZero","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: WeightedResolutionCharacteristicZero

This file documents the status of the WeightedResolutionCharacteristicZero roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done: the values of the invariant are well-ordered in bounded dimension. Layer 1 is partial. Its derivative-ideal calculus and its coefficient ideals, including the maximal-order theory of 1.4, exist for ideals of `k`-algebras, but there are no regular parameters at arbitrary points, no derivative ideals on schemes, and neither homogeneity nor formal decomposition. Layers 2 to 6 have not begun.

### Named results

- **Well-ordering of the values of the invariant** — `Γ_n ∪ {(0), ()}` is well-ordered for the invariant order, which is what makes the weighted algorithm terminate ([`isWF_valueSet_union`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeightedResolution/ValueSet.html#TauCeti.WeightedResolution.isWF_valueSet_union); Abramovich–Temkin–Włodarczyk, Theorem 1.2.2).
- **The closed form of the value sets** — a sequence lies in `Γ_n` exactly when it has between one and `n` entries and its orders `b₁ = a₁`, `bᵢ = aᵢ·∏_{j<i}(bⱼ − 1)!` are positive integers ([`mem_valueSet_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeightedResolution/ValueSet.html#TauCeti.WeightedResolution.mem_valueSet_iff)).
- **The order drops by exactly one under derivatives** — over a field of characteristic zero, at a regular prime, the derivative ideal has order one less than the ideal ([`Ideal.orderAt_derivativeIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/Order/Basic.html#Ideal.orderAt_derivativeIdeal)).
- **Derivatives lower the coefficient filtration by exactly one** — in a `ℚ`-algebra with `D^a(I) = R`, `D(G_{s+1}(I, a)) = G_s(I, a)`. Consequently each `G_s` has the maximal contact ideal of `(I, a)`, and at a regular point of order `a` it has order exactly `s` ([`Ideal.derivativeIdeal_coefficientFiltration_ideal_succ`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/CoefficientIdeal/MaxOrder.html#Ideal.derivativeIdeal_coefficientFiltration_ideal_succ), [`Ideal.orderAt_coefficientFiltration_ideal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/CoefficientIdeal/MaxOrder.html#Ideal.orderAt_coefficientFiltration_ideal); Kollár, Proposition 99).
- **The coefficient ideal is D-balanced** — `(D^i C(I, a))^{a!} ⊆ C(I, a)^{a!−i}`, proved together with the Veronese identity `C(I, a)^j = G_{j·a!}` by a combinatorial argument on sub-multisets of exact weight ([`Ideal.iterate_derivativeIdeal_coefficientIdeal_pow_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/CoefficientIdeal/Balanced.html#Ideal.iterate_derivativeIdeal_coefficientIdeal_pow_le), [`Ideal.coefficientIdeal_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/CoefficientIdeal/Balanced.html#Ideal.coefficientIdeal_pow)).

### Notable definitions and infrastructure

- **The invariant order** — finite sequences of rationals in which a proper initial segment counts as larger, with the empty sequence, the invariant of the zero ideal, on top ([`Invariant`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeightedResolution/Invariant.html#TauCeti.WeightedResolution.Invariant)).
- **Coefficient filtrations and coefficient ideals** — `G_j(I, a)`, the sum of the products of iterated derivative ideals of weight at least `j`. It is the graded piece of a coefficient algebra in `R[T]` that is generated in degrees at most `a`, and `C(I, a) = G_{a!}`. The invariant of 3.1 will be read off from these ideals ([`Ideal.coefficientFiltration`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/CoefficientIdeal/Basic.html#Ideal.coefficientFiltration), [`Ideal.coefficientIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/CoefficientIdeal/Basic.html#Ideal.coefficientIdeal)).
- **Upper semicontinuity of the stalk order** — on a smooth scheme over a field of characteristic zero, the order of an ideal sheaf is upper semicontinuous. This is the one scheme-level piece of 1.2 in the tree ([`upperSemicontinuous_stalkOrder`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/MarkedIdeal/Closed.html#AlgebraicGeometry.Scheme.IdealSheafData.upperSemicontinuous_stalkOrder)).

### Roadmap coverage

Layer 0 is done: every item of 0.1 and 0.2 is proved. Layer 1 is partial. For ideals of a `k`-algebra, 1.2 has the derivative ideal with sums, the Leibniz inclusion, localization and the drop of the order by one at regular primes. On smooth schemes, 1.2 has only the semicontinuity of the stalk order. 1.4 is proved at the ring level except for two items: restriction to a hypersurface, and the equality under smooth pullback, of which only the inclusion `C(I·S, a) ⊆ C(I, a)·S` exists. The MC-invariance of the `G_j` from 1.4 is proved, but the automorphism criterion of 1.3 is not. Also missing are regular parameters with dual derivations at arbitrary points (1.1), scheme-level derivative and coefficient ideals, homogeneity (1.5) and formal decomposition (1.6). Layers 2 to 6 are untouched: the tree holds no centres, no admissibility, no invariant of an ideal at a point and no weighted blow-up.

## The frontier

- **Smooth pullback and restriction for coefficient ideals (1.2, 1.4)** — the inclusions `D(I)·S ⊆ D(I·S)` and `G_j(I, a)·S ⊆ G_j(I·S, a)` for smooth `R → S`, and `G_j(I|_H, a) ⊆ G_j(I, a)|_H` for a hypersurface `H = V(x)`. The opposite inclusion for pullback already exists.
- **Parameters and derivative ideals on smooth schemes (1.1–1.2)** — regular parameters with dual derivations at an arbitrary point, the completion statement, and the derivative ideal as an ideal sheaf with the order dropping by one at every point.
- **Invariance under automorphisms and homogeneity (1.3, 1.5)** — the criterion that `I` is preserved by `x_i ↦ x_i + b_i` exactly when `B·D(I) ⊆ I`, then its étale realisation. The MC-invariance of every `G_j` that it consumes is proved.
- **Formal decomposition (1.6)** — the splitting of `Ĝ_j` along a maximal contact element in the completion. The D-balanced property it reads through `x₁ ↦ 0` is now available.
- **Centres and the invariant at a point (2.1, 3.1)** — these need WeightedBlowUps' centres and valuative `ℚ`-ideals, of which the tree index shows nothing. Layers 4.2 to 6 are further blocked on the Deligne–Mumford stacks of SchemeAndStackFoundations and StackPointsAndResidualGerbes.
