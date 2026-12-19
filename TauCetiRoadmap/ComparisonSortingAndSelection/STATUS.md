<!--tauceti-status:v1 {"roadmap":"ComparisonSortingAndSelection","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"exact complexity for n at most 5 via merge insertion; all of merging (2.3)","state":"partial"},{"id":"Layer 3","remaining":"the second smallest, complexity n + ⌈log₂ n⌉ − 2 (3.3)","state":"partial"},{"id":"Layer 4","remaining":"IsStandard and stage characterisation of depth (4.1), standard form (4.4), odd-even merge sort (4.5)","state":"partial"},{"id":"Layer 5","remaining":"odd-even transposition network (5.3)","state":"partial"}],"readme_sha":"f2016c0ad5189cb017e9e7016cfeb960c9bd01486733355a950cf89c17fa5127","roadmap":"ComparisonSortingAndSelection","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: ComparisonSortingAndSelection

This file documents the status of the ComparisonSortingAndSelection roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The comparison-tree foundations, the lower bounds for sorting, the zero–one principle, the size and depth bounds for sorting networks and de Bruijn's criterion are done, and selection has the exact complexities of the minimum and of the minimum and maximum together. Sorting upper bounds, selection, comparator networks and primitive networks are each partly done. Merging, the second smallest, the standard form, Batcher's construction and the odd–even transposition network have not begun.

### Named results

- **The lower bound for sorting** — a comparison tree that recovers the ranking of every input of `n` distinct items makes at least ⌈log₂ n!⌉ comparisons on some input ([`exists_clog_factorial_le_cost`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Sorting.html#TauCeti.CompTree.exists_clog_factorial_le_cost)) and at least log₂ n! on average ([`logb_factorial_le_average_cost`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Sorting.html#TauCeti.CompTree.logb_factorial_le_average_cost)), with the Stirling form `n log₂ n − n / ln 2` in both versions.
- **The complexity of finding the minimum and maximum together** — for `n ≥ 1` exactly ⌈3n/2⌉ − 2 comparisons are needed in the worst case and suffice ([`isComparisonComplexity_min_max`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Selection/MinMax.html#TauCeti.isComparisonComplexity_min_max)), by an adversary for the lower bound and a paired scan for the upper. The minimum alone takes exactly `n − 1` ([`isComparisonComplexity_min`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Selection.html#TauCeti.isComparisonComplexity_min)).
- **The zero–one principle** — a comparator network that sorts every input of zeros and ones sorts every input from every linear order ([`sorts_of_sorts_bool`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/Basic.html#TauCeti.ComparatorNetwork.sorts_of_sorts_bool)).
- **Size and depth bounds for sorting networks** — a network on `n` wires that sorts Boolean inputs has at least ⌈log₂ n!⌉ comparators ([`clog_factorial_le_length`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/ComparisonTree.html#TauCeti.ComparatorNetwork.clog_factorial_le_length)) and depth at least ⌈log₂ n⌉ ([`clog_le_depth`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/Depth.html#TauCeti.ComparatorNetwork.clog_le_depth)). The networks need not be standard.
- **De Bruijn's criterion** — a network of adjacent comparators sorts every input if and only if it sorts the decreasing input ([`sorts_iff_monotone_apply_rev`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/Primitive.html#TauCeti.ComparatorNetwork.IsPrimitive.sorts_iff_monotone_apply_rev)). With the exchanges–inversions identity, such a sorting network has at least C(n, 2) comparators ([`choose_two_le_length`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/Primitive.html#TauCeti.ComparatorNetwork.IsPrimitive.choose_two_le_length)).

### Notable definitions and infrastructure

- **Comparison complexity** — [`IsComparisonComplexity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Complexity.html#TauCeti.IsComparisonComplexity) packages "some tree of depth `v` solves it, and every solving tree costs `v` somewhere". Pruning shows this is the least depth of a solving tree, and it is the form in which the selection and merging targets are stated.
- **Kraft's inequality for a comparison tree** — [`sum_two_inv_pow_cost_le_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Counting.html#TauCeti.CompTree.sum_two_inv_pow_cost_le_one) turns pairwise different outputs into worst-case and total-cost bounds, and drives every counting lower bound.
- **Networks as comparison trees** — [`toCompTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/ComparisonTree.html#TauCeti.ComparatorNetwork.toCompTree) simulates a network by a tree of depth equal to its length, so the tree bounds transfer to networks.

### Roadmap coverage

Layer 1 (comparison trees, complexity, counting bounds) is done. Layer 2 is partial: the worst-case and average lower bounds and the binary insertion upper bound are proved, but the exact complexity ⌈log₂ n!⌉ for `n ≤ 5` and all of merging (2.3) are missing. Layer 3 is partial: the minimum (3.1) and the minimum with the maximum (3.2) are done, and the second smallest (3.3) is missing. Layer 4 is partial: networks, depth, the zero–one principle and the size and depth lower bounds are done. In 4.1 the standard-network predicate and the characterisation of depth by stages are missing, and the standard form (4.4) and odd–even merge sort (4.5) have not started. Layer 5 is partial: the exchanges–inversions identity, the C(n, 2) bound and de Bruijn's criterion (5.1–5.2) are proved, and the odd–even transposition network (5.3) is not.

## The frontier

- **Odd–even transposition, 5.3** — define the rounds and the network, show it is primitive with exactly C(n, 2) comparators, and show it sorts. By de Bruijn's criterion it is enough to follow the decreasing input.
- **The second smallest, 3.3** — the complexity `n + ⌈log₂ n⌉ − 2`: a knockout tournament for the upper bound and Kislitsyn's weight adversary for the lower. The paired-scan and adversary machinery of 3.2 is the nearest model.
- **Merging, 2.3** — the admissible rankings `mergeInputs`, the counting bound ⌈log₂ C(m + k, m)⌉, the merge tree of depth `m + k − 1`, and the exact complexity `2m − 1` for equal lengths by the alternating-ranking adversary.
- **Sorting five items, 2.2** — a depth-7 merge-insertion tree for five items. Small cases plus the existing lower bound then give complexity ⌈log₂ n!⌉ for `n ≤ 5`.
- **Standard form and Batcher's network, 4.1, 4.4–4.5** — define standard networks and the stage characterisation of depth, prove every Boolean sorting network can be made standard without growing in size or depth, then build the odd–even merge sorting network with its exact size and depth.
