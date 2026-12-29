<!--tauceti-status:v1 {"roadmap":"ExpanderConstructions","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Examples: cycles, the Petersen graph, complete graphs with loops and the identity map","state":"done"},{"id":"Layer 2","remaining":"Examples: squares of cycles and K₃ ⊗ C₅","state":"done"},{"id":"Layer 3","remaining":"Examples: the replacement counterexample to the printed Theorem 6.4, K₅ ⓡ K₄, and the loop and cycle zig-zag checks","state":"done"},{"id":"Layer 4","remaining":"Examples: the degenerate family at d = 1; a concrete base graph is out of scope","state":"done"}],"readme_sha":"02321f4ae7a027f46f2634adfe86f9cd472c3d2f55257dba3187c47505521a87","roadmap":"ExpanderConstructions","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: ExpanderConstructions

This file documents the status of the ExpanderConstructions roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is proved. The explicit zig-zag expander family has `λ ≤ 1/2` at every level, with the base graph taken as a hypothesis as the roadmap intends. Every numbered milestone of all four layers is in the tree, and so is the sharpness of the zig-zag bound on `K₅ ⓩ K₄`. What remains is most of the README's worked examples. Of those, the complete graphs and the sharpness instance are done.

### Named results

- **The explicit expander family** — if `H` is involutive with `λ(H) ≤ 1/4`, every graph in the sequence `G₀ = H²`, `G_(n+1) = G_n² ⓩ H` has `λ ≤ 1/2`. This is Hoory–Linial–Wigderson's Proposition 9.2 ([`zigZagFamily_spec`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Family.html#TauCeti.zigZagFamily_spec)).
- **The zig-zag theorem** — for involutive `R` and `S`, `λ(R ⓩ S) ≤ f(λ(R), λ(S))`, hence at most `λ(R) + λ(S)`. The proof factors the product's normalized adjacency as [`B Ã B`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag/Basic.html#Equiv.Perm.normAdj_zigZag) (Reingold–Vadhan–Wigderson, Theorem 4.3; [`secondEigenvalue_zigZag_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag/Basic.html#TauCeti.secondEigenvalue_zigZag_le)).
- **Sharpness of the zig-zag bound** — for the complete graphs `K₅` and `K₄` with their standard labellings, `λ(K₅ ⓩ K₄) = (1 + √10)/9 = f(1/4, 1/3)`, so the bound cannot be improved ([`secondEigenvalue_zigZag_completeRotation_four_three_eq_zigZagBound`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag/Complete.html#TauCeti.secondEigenvalue_zigZag_completeRotation_four_three_eq_zigZagBound)).
- **The power and tensor theorems** — `λ(Rᵗ) = λ(R)ᵗ` for `t ≥ 1`, and `λ(R ⊗ S) = max(λ(R), λ(S))` when the vertex and port sets are nonempty. Both are equalities where the source states upper bounds ([`secondEigenvalue_rotationPower`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Power.html#TauCeti.secondEigenvalue_rotationPower), [`secondEigenvalue_rotationTensor`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Tensor.html#TauCeti.secondEigenvalue_rotationTensor)).
- **The replacement-product bound** — `λ(R ⓡ S)³ ≤ p f(λ(R), λ(S)) + (1 − p)` with `p = D²/(D + 1)³`. This is the corrected orientation of Reingold–Vadhan–Wigderson's Theorem 6.4, whose printed form is false ([`secondEigenvalue_replacement_pow_three_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Replacement.html#TauCeti.secondEigenvalue_replacement_pow_three_le)).

### Notable definitions and infrastructure

- **The spectral parameter** [`secondEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Spectral.html#TauCeti.secondEigenvalue) is a supremum of the quadratic form on zero-sum vectors. For an involution on at least two vertices it is [identified](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Spectral.html#TauCeti.isGreatest_secondEigenvalue) with the largest absolute eigenvalue off the constants. It depends only on adjacency counts, and this is what lets the family's induction rename ports.
- **The comparison with simple graphs** — when a rotation map realizes a simple graph on at least two vertices, the number of ports times `λ` is the graph's nontrivial spectral radius ([`card_mul_secondEigenvalue_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/SimpleGraph.html#TauCeti.card_mul_secondEigenvalue_eq)). This lets adjacency-eigenvalue computations for simple graphs give values of `λ`.
- **Realization of regular multigraphs** — every symmetric natural-number matrix whose rows all sum to the number of ports is the adjacency count of an involutive rotation map ([`exists_involutive_adjCount_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Basic.html#TauCeti.exists_involutive_adjCount_eq)). So every regular multigraph can be fed to the products.

### Roadmap coverage

All four layers are done as far as their numbered milestones go. Layer 1 has adjacency counts, the realization theorem, the compression formula, the spectral API of `λ` and the simple-graph comparison. Layer 2 has powers and tensor products, with equalities for `λ`. Layer 3 has the zig-zag theorem in all three forms, its sharpness on `K₅ ⓩ K₄`, and the replacement bound. Layer 4 has port renaming, the family and its specification. Its vertex types use the general [`IteratedProd`](https://taucetiproject.org/docs/TauCeti/Data/IteratedProd.html#TauCeti.IteratedProd) instead of the README's `zigZagFamilyVertex`. The Examples sections are mostly unwritten. The tree has the complete graph [`completeRotation`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Complete.html#TauCeti.completeRotation) with `λ = 1/n` on `n + 1` vertices, and the `K₅ ⓩ K₄` value. A search of the tree index turned up no rotation maps for cycles, the Petersen graph or complete graphs with loops, and none of the other Checks. The base graph for Layer 4 is outside the roadmap's scope, so the family stays conditional.

## The frontier

- **The printed replacement bound fails** — the replacement product of the two-vertex complete graph with loops with itself has `λ³ = (7 + 5√2)/27`, which exceeds the printed `4/27`. Formalizing this would record why the orientation was corrected. It needs the complete graph with loops as a rotation map and the spectrum of a 4 × 4 matrix.
- **`K₅ ⓡ K₄`** — the README gives `λ = 3/4` for this replacement product. The labelled complete graphs it needs are now in the tree.
- **Cycles** — `λ(C₅) = cos(π/5)` and `λ(C₄) = 1`, together with `λ(C₅²)` for powers and `K₃ ⊗ C₅` for tensors. No cycle rotation map exists yet.
- **The Petersen graph** — `λ = 2/3`, which by the simple-graph comparison reduces to its adjacency spectrum.
- **Degenerate and loop examples** — the complete graph with loops (`λ = 0`), the identity map (`λ = 1`), and the family at `d = 1`.
