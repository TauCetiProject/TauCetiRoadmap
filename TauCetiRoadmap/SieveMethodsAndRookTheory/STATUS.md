<!--tauceti-status:v1 {"roadmap":"SieveMethodsAndRookTheory","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 symmetric case and Prop. 2.2.2, §1.3 unit Hessenberg expansion and determinantal sieve, §1.4 descent-set determinants and q-analogues","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"f2be7359fe62d2ee43570baf143a10367467471ea28eadb1543459649fa4c6bc","roadmap":"SieveMethodsAndRookTheory","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: SieveMethodsAndRookTheory

This file documents the status of the SieveMethodsAndRookTheory roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The weighted inclusion–exclusion of §1.1 is done. The rest of Layer 1 (the symmetric case, the determinantal sieve and the descent-set determinants) has not begun, and neither have Layer 2 (involutions) and Layer 3 (rook theory).

### Named results

- **The sieve formula** — the total weight of the objects with none of the properties is the alternating sum, over all sets Y of properties, of the weight of the objects having every property in Y (Stanley (2.5)): [`exactWeight_empty_eq_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.exactWeight_empty_eq_sum). There is also a [version grouped by the size of Y](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.exactWeight_empty_eq_sum_powersetCard), Stanley (2.6)–(2.7).
- **Inclusion–exclusion inversion** — the weight of the objects whose property set is exactly T is recovered from the "at least" weights by a signed sum over supersets of T ([`exactWeight_eq_sum_superset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.exactWeight_eq_sum_superset), (2.4)), and from the "at most" weights by a signed sum over subsets ([`exactWeight_eq_sum_subset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.exactWeight_eq_sum_subset), (2.8)).
- **The polynomial sieve** — `Σ_X f_=(X) (y + 1)^{#X} = Σ_Y f_≥(Y) y^{#Y}` over any commutative semiring ([`sum_exactWeight_mul_add_one_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.sum_exactWeight_mul_add_one_pow), (2.25)), with its shifted form in `x − 1` over a commutative ring ([`sum_exactWeight_mul_X_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.sum_exactWeight_mul_X_pow), (2.24)).

### Notable definitions and infrastructure

- **Property-count weights** — [`exactWeight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.exactWeight), [`atLeastWeight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.atLeastWeight) and [`atMostWeight`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.atMostWeight), Stanley's `f_=`, `f_≥`, `f_≤`. Every later sieve statement in the roadmap is phrased in terms of these, including the determinantal sieve of §1.3 and the hit-number identities of Layer 3.
- **The set-family bridge** — [`atLeastWeight_setFamily`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PropertyCounts.html#TauCeti.atLeastWeight_setFamily) identifies the "at least T" weight for membership properties with the weight of an intersection. This is what lets the derangement and ménage applications use Mathlib's inclusion–exclusion.

### Roadmap coverage

Layer 1 is partial. §1.1 is complete, both inversion formulas, both polynomial forms and the set-family bridge included. I searched the tree for §1.2–§1.4 and found nothing: no symmetric-case or finite-difference form (Proposition 2.2.2), no cut sequences, no unit Hessenberg expansion or determinantal sieve (Proposition 2.2.6), and no descent-set determinants or their q-analogues. Layers 2 and 3 are untouched. I found no sign-reversing involutions on signed sets, no involution principle or sieve equivalence, and no rook numbers, hit numbers, ménage board or Ferrers boards. Tau Ceti does already have generic results about sums over an involution, such as [`Finset.sum_eq_sum_of_involution`](https://taucetiproject.org/docs/TauCeti/Algebra/BigOperators/Finset/Involution.html#Finset.sum_eq_sum_of_involution), and these may help with Layer 2.

## The frontier

- **The symmetric case (§1.2)** — the next step from §1.1. Remaining: when `f_=` or `f_≥` depends only on `#T`, give the binomial forms; give the inverse of the Pascal matrix; and prove Proposition 2.2.2, which expresses the count as an iterated forward difference `Δⁿ g (0)`. Derangements are the natural check.
- **The determinantal sieve (§1.3)** — remaining: the cut sequence, the expansion of a unit Hessenberg determinant, and Proposition 2.2.6. These depend only on §1.1, which is now in place.
- **Descent-set determinants (§1.4)** — `β_n(S)` as a determinant of binomial coefficients, and its inversion-weighted analogue with Gaussian binomials. This needs §1.3 and the descent-class counts from WordAndPermutationStatistics.
- **Sign-reversing involutions and the involution principle (Layer 2)** — independent of Layer 1. Remaining: everything, from the fixed-point count of a sign-reversing involution through the Garsia–Milne bijection and sieve equivalence.
- **Rook and hit numbers (§3.1–§3.2)** — remaining: everything. The identity `Σ_j C(j, k) N_j = r_k (n − k)!` is the gateway to Touchard's ménage formula and the Ferrers factorization.
