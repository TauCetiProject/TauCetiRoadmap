<!--tauceti-status:v1 {"roadmap":"ComparisonSortingAndSelection","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"exact complexity for n at most 5 via merge insertion; all of merging (2.3)","state":"partial"},{"id":"Layer 3","remaining":"minimum, minimum and maximum together, second smallest","state":"untouched"},{"id":"Layer 4","remaining":"IsStandard and stage characterisation of depth (4.1), standard form (4.4), odd-even merge sort (4.5)","state":"partial"},{"id":"Layer 5","remaining":"de Bruijn decreasing-input criterion (5.2), odd-even transposition network (5.3)","state":"partial"}],"readme_sha":"f2016c0ad5189cb017e9e7016cfeb960c9bd01486733355a950cf89c17fa5127","roadmap":"ComparisonSortingAndSelection","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ComparisonSortingAndSelection

This file documents the status of the ComparisonSortingAndSelection roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The comparison-tree foundations are complete, as are the lower bounds for sorting, the zero–one principle and the size and depth lower bounds for sorting networks. Sorting upper bounds, comparator networks and primitive networks are each partly done. Merging, all of selection, the standard form, Batcher's construction and the odd–even transposition network have not begun.

### Named results

- **The lower bound for sorting** — a comparison tree that recovers the ranking of every input of `n` distinct items makes at least ⌈log₂ n!⌉ comparisons on some input ([`exists_clog_factorial_le_cost`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Sorting.html#TauCeti.CompTree.exists_clog_factorial_le_cost)) and at least log₂ n! on average ([`logb_factorial_le_average_cost`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Sorting.html#TauCeti.CompTree.logb_factorial_le_average_cost)). The Stirling form `n log₂ n − n / ln 2` is also proved, both for some input and on average.
- **The zero–one principle** — a comparator network that sorts every input of zeros and ones sorts every input from every linear order ([`sorts_of_sorts_bool`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/Basic.html#TauCeti.ComparatorNetwork.sorts_of_sorts_bool)).
- **Size and depth bounds for sorting networks** — a network on `n` wires that sorts Boolean inputs has at least ⌈log₂ n!⌉ comparators ([`clog_factorial_le_length`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/ComparisonTree.html#TauCeti.ComparatorNetwork.clog_factorial_le_length)) and depth at least ⌈log₂ n⌉ ([`clog_le_depth`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/Depth.html#TauCeti.ComparatorNetwork.clog_le_depth)). The networks need not be standard.
- **The size of a primitive sorting network** — exchanges plus output inversions equal input inversions for any network of adjacent comparators ([`exchanges_add_card_inversions`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/Primitive.html#TauCeti.ComparatorNetwork.IsPrimitive.exchanges_add_card_inversions)), so such a network that sorts has at least C(n, 2) comparators ([`choose_two_le_length`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/Primitive.html#TauCeti.ComparatorNetwork.IsPrimitive.choose_two_le_length)).
- **The binary insertion bound** — some tree sorts `n` items with depth at most ⌈log₂ 1⌉ + ⋯ + ⌈log₂ n⌉ ([`exists_sorting_tree_depth_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Insertion.html#TauCeti.CompTree.exists_sorting_tree_depth_le)).

### Notable definitions and infrastructure

- **Comparison complexity** — [`IsComparisonComplexity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Complexity.html#TauCeti.IsComparisonComplexity) packages "some tree of depth `v` solves it, and every solving tree costs `v` somewhere". Pruning shows this is the least depth of a solving tree, the form in which the merging and selection targets are stated.
- **Kraft's inequality for a comparison tree** — [`sum_two_inv_pow_cost_le_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparisonTree/Counting.html#TauCeti.CompTree.sum_two_inv_pow_cost_le_one) turns pairwise different outputs into worst-case and total-cost bounds, and is the engine for every counting lower bound.
- **Networks as comparison trees** — [`toCompTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ComparatorNetwork/ComparisonTree.html#TauCeti.ComparatorNetwork.toCompTree) simulates a network by a tree of depth equal to its length, so the tree bounds transfer to networks.

### Roadmap coverage

Layer 1 (comparison trees, complexity, counting bounds) is done. Layer 2 is partial. The worst-case and average lower bounds and the binary insertion upper bound are proved. The exact complexity ⌈log₂ n!⌉ for `n ≤ 5` and all of merging (2.3) are missing. Layer 3 (selection) is untouched. Layer 4 is partial. Networks, depth, the zero–one principle and the size and depth lower bounds are done. Of 4.1, the standard-network predicate and the stage characterisation of depth are missing, and the standard form (4.4) and odd–even merge sort (4.5) have not started. Layer 5 is partial. The exchanges–inversions identity and the C(n, 2) bound are proved. The decreasing-input criterion (5.2) and the odd–even transposition network (5.3) are not.

## The frontier

- **Primitive networks, 5.2–5.3** — de Bruijn's criterion that a primitive network sorts iff it sorts the decreasing input, then the odd–even transposition network, which is primitive, sorts, and has exactly C(n, 2) comparators. The exchange machinery is in place.
- **Selection, Layer 3** — the minimum (`n − 1`), minimum and maximum together (⌈3n/2⌉ − 2) and second smallest (`n + ⌈log₂ n⌉ − 2`). These need adversary arguments rather than counting, but comparison complexity and reversal are ready.
- **Merging, 2.3** — the admissible rankings `mergeInputs`, the counting bound ⌈log₂ C(m + k, m)⌉, and the exact complexity `2m − 1` for equal lengths by the alternating-ranking adversary.
- **Sorting five items, 2.2** — a depth-7 merge-insertion tree for five items. Small cases plus the existing lower bound then give complexity ⌈log₂ n!⌉ for `n ≤ 5`.
- **Standard form and Batcher's network, 4.4–4.5** — define standard networks, prove every Boolean sorting network can be made standard without growing in size or depth, then build the odd–even merge sorting network with its exact size and depth.
