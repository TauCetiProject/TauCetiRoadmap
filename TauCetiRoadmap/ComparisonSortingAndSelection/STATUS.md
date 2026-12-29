<!--tauceti-status:v1 {"roadmap":"ComparisonSortingAndSelection","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"exact complexity ⌈log₂ n!⌉ for n ≤ 5, via a depth-7 merge-insertion tree for five items (2.2)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"IsStandard and the stage characterisation of depth (4.1), standard form (4.4), odd–even merge sort (4.5)","state":"partial"},{"id":"Layer 5","remaining":"odd–even transposition network is standard with depth n for n ≥ 3 (last bullet of 5.3)","state":"partial"}],"readme_sha":"f2016c0ad5189cb017e9e7016cfeb960c9bd01486733355a950cf89c17fa5127","roadmap":"ComparisonSortingAndSelection","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: ComparisonSortingAndSelection

This file documents the status of the ComparisonSortingAndSelection roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several layers are done: the comparison-tree foundations, all of selection, and merging, along with the lower bounds for sorting, the zero–one principle, the size and depth bounds for networks, de Bruijn's criterion and the odd–even transposition network. Not yet begun: sorting up to five items exactly, the depth and standardness of the odd–even transposition network, and standard networks with the standard form and Batcher's odd–even merge sort.

### Named results

- **The lower bound for sorting.** A comparison tree that recovers the ranking of every input of `n` distinct items makes at least ⌈log₂ n!⌉ comparisons on some input ([`exists_clog_factorial_le_cost`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Sorting.html#TauCeti.CompTree.exists_clog_factorial_le_cost)). It also makes at least log₂ n! comparisons on average ([`logb_factorial_le_average_cost`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Sorting.html#TauCeti.CompTree.logb_factorial_le_average_cost)).
- **The exact complexities of selection.** Finding the smallest and the largest of `n ≥ 1` items together takes exactly ⌈3n/2⌉ − 2 comparisons ([`isComparisonComplexity_min_max`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Selection/MinMax.html#TauCeti.isComparisonComplexity_min_max)). Finding the second smallest of `n ≥ 2` items takes exactly n + ⌈log₂ n⌉ − 2 ([`isComparisonComplexity_second`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Selection/Second.html#TauCeti.isComparisonComplexity_second)). Both match an explicit tree with a worst-case lower bound.
- **The complexity of merging.** Merging two sorted sequences of length `m` takes exactly 2m − 1 comparisons ([`isComparisonComplexity_merge_self`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Merging.html#TauCeti.isComparisonComplexity_merge_self)). For `m = 5` that is 9, one more than the counting bound ⌈log₂ C(2m, m)⌉ gives.
- **The zero–one principle.** A comparator network that sorts every input of zeros and ones sorts every input from every linear order ([`sorts_of_sorts_bool`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/Basic.html#TauCeti.ComparatorNetwork.sorts_of_sorts_bool)).
- **Optimal primitive sorting networks.** A network of adjacent comparators sorts if and only if it sorts the decreasing input ([`sorts_iff_monotone_apply_rev`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/Primitive.html#TauCeti.ComparatorNetwork.IsPrimitive.sorts_iff_monotone_apply_rev)), and such a network needs at least C(n, 2) comparators. The odd–even transposition network sorts ([`sorts_oddEvenTransposition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/OddEvenTransposition.html#TauCeti.ComparatorNetwork.sorts_oddEvenTransposition)) with exactly that many, so the bound is attained for every `n`.

### Notable definitions and infrastructure

- **Comparison complexity.** [`IsComparisonComplexity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Complexity.html#TauCeti.IsComparisonComplexity) packages two facts: some tree of depth `v` solves the problem, and every tree that solves it costs `v` on some input. Pruning shows that this is the least depth of a solving tree. Every exact result above is stated in this form.
- **Kraft's inequality for a comparison tree.** [`sum_two_inv_pow_cost_le_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Counting.html#TauCeti.CompTree.sum_two_inv_pow_cost_le_one) turns pairwise different outputs into worst-case and total-cost bounds. It drives the counting lower bounds for sorting, for merging and for networks.
- **Comparison certificates.** [`connected_of_comparison_certificate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Selection.html#TauCeti.CompTree.Solves.connected_of_comparison_certificate) shows that the comparisons on the branch of a selecting tree connect all the items. From this, selecting any fixed rank costs at least `n − 1` on every ranking.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 3** is done. It covers one rank and the minimum (3.1), the minimum with the maximum (3.2), and the second smallest (3.3).
- **Layer 2** is partial. The sorting lower bounds, binary insertion and all of merging (2.3) are proved. Missing is the exact complexity ⌈log₂ n!⌉ of sorting for `n ≤ 5`, which needs the five-item merge-insertion tree of depth 7.
- **Layer 4** is partial. Done: networks, wire depth, the zero–one principle, and the lower bounds ⌈log₂ n!⌉ on size and ⌈log₂ n⌉ on depth. Missing: the standard-network predicate, the characterisation of depth by stages (4.1), the standard form (4.4) and odd–even merge sort (4.5).
- **Layer 5** is partial. Exchanges and inversions, the C(n, 2) bound, de Bruijn's criterion, and the sorting property and exact size of the odd–even transposition network are proved. The last bullet of 5.3 is missing: the network is standard, and its depth is `n` for `n ≥ 3`.

## The frontier

- **The depth of odd–even transposition, 5.3.** Show that the network is standard and has depth `n` for `n ≥ 3`, `1` for `n = 2` and `0` below. The rounds and their sizes are already in place. Standardness needs the predicate from 4.1, which does not exist yet.
- **Sorting five items, 2.2.** Build a merge-insertion tree of depth 7 on five items. Together with binary insertion for `n ≤ 4` and the existing lower bound, it gives complexity ⌈log₂ n!⌉ for `n ≤ 5`.
- **Standard networks and depth by stages, 4.1.** Define `IsStandard` and show that a standard network fixes monotone inputs. Characterise depth as the least number of stages. Both are prerequisites for 4.4 and 4.5.
- **Standard form, 4.4.** Show that every Boolean sorting network can be made standard without growing in size or in depth.
- **Batcher's odd–even merge sort, 4.5.** Build the merge network and the sorting network on `2^k` wires, with their exact comparator count and depth `k(k + 1)/2`.
