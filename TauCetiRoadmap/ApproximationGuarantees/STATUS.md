<!--tauceti-status:v1 {"roadmap":"ApproximationGuarantees","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"existence of a pricing whose tight sets cover the system (1.4); the 1.2 tightness family and entry-count bound are not among landed declarations","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"3.1-3.4: tour lengths, shortcutting, tree and matching lower bounds, doubling and tree-plus-matching tours","state":"partial"},{"id":"Layer 4","remaining":"4.1-4.3: loads and list schedules, Graham's two makespan bounds, the bin packing bound","state":"partial"}],"readme_sha":"e80e4a3575c17367d02c2d42b7dc623fbcb6d914f56c1ebbc1d07b0bcaf997c0","roadmap":"ApproximationGuarantees","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ApproximationGuarantees

This file documents the status of the ApproximationGuarantees roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (set systems) is nearly complete: the harmonic bound, rounding by frequency and pricing are all proved against fractional covers. Layers 3 and 4 each have one isolated target done, the farthest-first bound and the knapsack prefix bound. Layer 2 (graphs) and the tour, scheduling and bin-packing parts of Layers 3 and 4 have not begun.

### Named results

- **The harmonic bound (Johnson, Lovász, Chvátal)** — for nonnegative costs and sets of at most `d` elements, every greedy sequence costs at most `H_d` times every fractional cover, and hence every cover ([`IsGreedy.sum_cost_le_harmonic_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/GreedyCover.html#TauCeti.IsGreedy.sum_cost_le_harmonic_mul); unit-cost form [`IsGreedy.length_le_harmonic_mul_card`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/GreedyCover.html#TauCeti.IsGreedy.length_le_harmonic_mul_card)).
- **Rounding by frequency (Hochbaum)** — if every element lies in at most `f` sets and `x` is a fractional cover, the sets with `1 ≤ f * x i` form a cover of cost at most `f` times that of `x` ([`IsFractionalCover.covers_and_finsum_cost_le_mul_of_card_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/FractionalCover.html#TauCeti.IsFractionalCover.covers_and_finsum_cost_le_mul_of_card_le)).
- **The pricing bound (Bar-Yehuda, Even)** — for any pricing, the sets it pays exactly cost at most `f` times any fractional cover ([`IsFractionalCover.finsum_tight_cost_le_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/FractionalCover.html#TauCeti.IsFractionalCover.finsum_tight_cost_le_mul)).
- **Gonzalez's farthest-first bound** — a farthest-first list covers a pseudometric space within twice the radius of any set of at most as many centres, without assuming the space is finite ([`IsFarthestFirst.exists_dist_le_two_mul`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/FarthestFirst.html#List.IsFarthestFirst.exists_dist_le_two_mul)).
- **The half bound for knapsacks** — when items are sorted by nonincreasing value per unit weight, every set of items lighter than the first `k + 1` is worth at most twice the larger of the first `k` items together and item `k` alone ([`sum_value_le_two_mul_max`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/Knapsack.html#TauCeti.sum_value_le_two_mul_max), resting on [prefix dominance](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/Knapsack.html#TauCeti.sum_value_le_sum_prefix)).

### Notable definitions and infrastructure

- **Fractional covers with weak duality** ([`IsFractionalCover`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/FractionalCover.html#TauCeti.IsFractionalCover), [`IsFractionalCover.sum_le_sum_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/FractionalCover.html#TauCeti.IsFractionalCover.sum_le_sum_mul)) — the common lower bound behind all three Layer 1 theorems. The indicator of a cover is a fractional cover of the same cost, so each bound also holds against integral covers. These definitions are also what the Layer 2 rounding and pricing corollaries will need.
- **Greedy sequences and gains** ([`IsGreedy`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/GreedyCover.html#TauCeti.IsGreedy), [`gain`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/GreedyCover.html#TauCeti.gain)) — a greedy rule is encoded as a list, so every way of breaking ties is covered. For nonnegative costs, every greedy list extends to a complete one whose entries form a cover ([`IsGreedy.exists_extension_cover`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SetFamily/GreedyCover.html#TauCeti.IsGreedy.exists_extension_cover)).
- **Farthest-first lists** ([`List.IsFarthestFirst`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/FarthestFirst.html#List.IsFarthestFirst)) — defined in the same list-based style, with a characterisation one entry at a time.

### Roadmap coverage

**Layer 1** is partial. 1.1 (fractional covers, weak duality, comparison with covers) and 1.3 (rounding) are done. In 1.2 the harmonic bound, its unit-cost form, the extension to a cover and the absence of repeated entries are proved. The tightness family and the bound on the number of entries by the number of elements do not appear among the landed declarations. In 1.4 the pricing bound is proved, but not the existence of a pricing whose tight sets cover the system. **Layer 2** is untouched. **Layer 3** is partial: 3.5 (farthest-first) is done, and 3.1–3.4 (tour lengths, shortcutting, trees and matchings below a tour, tours from trees) are untouched. **Layer 4** is partial: 4.4 (the prefix bound and the knapsack half bound) is done, and 4.1–4.3 (list schedules, Graham's bounds, bin packings) are untouched.

## The frontier

- **Pricing that covers (1.4)** — for nonnegative costs, show that some pricing makes every element lie in a tight set, so that the tight sets form a cover within a factor `f` of every cover. This is the last substantive piece of Layer 1.
- **Maximal matchings and vertex covers (2.1)** — a matching is maximal exactly when its vertices form a vertex cover, which gives the factor-2 comparison with the vertex cover number. This section is self-contained over Mathlib's matchings and vertex covers.
- **Half-integrality and persistency (2.2–2.3)** — Nemhauser–Trotter for the fractional vertex cover polyhedron. The rounding and pricing corollaries of 2.2 should now follow from the Layer 1 theorems with `f = 2`.
- **Tour lengths and shortcutting (3.1–3.2)** — `tourLength` and the sublist inequality. Everything else in Layer 3, from the tree and matching lower bounds to the doubling and Christofides–Serdyukov tours, depends on these.
- **List schedules (4.1–4.2)** — the definitions of loads, makespan and list schedules, then Graham's bounds `2 − 1/m` and `4/3 − 1/(3m)`. The bin-packing bound of 4.3 needs only `load` from 4.1.
