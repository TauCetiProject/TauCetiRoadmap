<!--tauceti-status:v1 {"roadmap":"ExpanderConstructions","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"92f8cd5bc11b8ae2bf5e068cf4f9a127991d6df13fcdf2ca4595fc9f415f53a0","roadmap":"ExpanderConstructions","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: ExpanderConstructions

This file documents the status of the ExpanderConstructions roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's summit is proved: the explicit zig-zag expander family has `λ ≤ 1/2` at every level, with the base graph as a hypothesis, as the roadmap intends. Every numbered milestone of all four layers is in the tree. Most of the README's worked examples are still missing; the main exception is the complete graph `Kₙ`, whose `λ = 1/(n − 1)` is proved.

### Named results

- **The explicit expander family** — if `H` is involutive with `λ(H) ≤ 1/4`, every graph in the sequence `G₀ = H²`, `G_(n+1) = G_n² ⓩ H` has `λ ≤ 1/2`. This is Hoory–Linial–Wigderson's Proposition 9.2 ([`zigZagFamily_spec`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Family.html#TauCeti.zigZagFamily_spec), [`secondEigenvalue_zigZagFamily_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Family.html#TauCeti.secondEigenvalue_zigZagFamily_le)).
- **The zig-zag theorem** — for involutive `R` and `S`, `λ(R ⓩ S) ≤ f(λ(R), λ(S))`. The additive form `λ(R) + λ(S)` and the spectral-gap form follow from it (Reingold–Vadhan–Wigderson, Theorem 4.3; [`secondEigenvalue_zigZag_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag.html#TauCeti.secondEigenvalue_zigZag_le), [`secondEigenvalue_zigZag_le_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag.html#TauCeti.secondEigenvalue_zigZag_le_add)).
- **The power and tensor theorems** — `λ(Rᵗ) = λ(R)ᵗ` for `t ≥ 1`, and `λ(R ⊗ S) = max(λ(R), λ(S))` when the vertex and port sets are nonempty. Both are equalities where the source states only upper bounds ([`secondEigenvalue_rotationPower`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Power.html#TauCeti.secondEigenvalue_rotationPower), [`secondEigenvalue_rotationTensor`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Tensor.html#TauCeti.secondEigenvalue_rotationTensor)).
- **The replacement-product bound** — `λ(R ⓡ S)³ ≤ p f(λ(R), λ(S)) + (1 − p)` with `p = D²/(D + 1)³`. This is the corrected orientation of Reingold–Vadhan–Wigderson's Theorem 6.4, whose printed form is false ([`secondEigenvalue_replacement_pow_three_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Replacement.html#TauCeti.secondEigenvalue_replacement_pow_three_le)).
- **Rotation maps of simple graphs** — if a rotation map realizes a simple graph on at least two vertices, the number of ports times `λ` is the graph's nontrivial spectral radius, the larger of `|λ₂|` and `|λₙ|`. This connects `λ` to adjacency-eigenvalue results for simple graphs ([`card_mul_secondEigenvalue_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/SimpleGraph.html#TauCeti.card_mul_secondEigenvalue_eq)).

### Notable definitions and infrastructure

- **The spectral parameter** [`secondEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Spectral.html#TauCeti.secondEigenvalue) is defined as a supremum of the quadratic form on zero-sum vectors. For an involution with at least two vertices it is [identified](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Spectral.html#TauCeti.isGreatest_secondEigenvalue) as the largest absolute eigenvalue off the constants. It depends only on the adjacency counts, so renaming ports does not change it, and that is what the family's induction needs.
- **The zig-zag product** [`zigZag`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag.html#TauCeti.zigZag) has the matrix factorization [`B Ã B`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag.html#Equiv.Perm.normAdj_zigZag), which reduces the zig-zag theorem to linear algebra. The replacement product reuses the factorization through the cubed matrix.
- **Realization of regular multigraphs** — every symmetric natural-number matrix whose rows all sum to the number of ports is the adjacency count of an involutive rotation map ([`exists_involutive_adjCount_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Basic.html#TauCeti.exists_involutive_adjCount_eq)). So every `d`-regular multigraph, and in particular every `d`-regular simple graph, can be fed to the products.

### Roadmap coverage

All four layers are done. Layer 1 covers adjacency counts, the realization theorem, the compression formula, the full spectral API of `λ` and the simple-graph comparison. Layer 2 has powers and tensor products, with equalities for `λ`. Layer 3 has the zig-zag theorem in all three forms and the replacement bound. Layer 4 has port renaming, the family and its specification. The vertex types use a general iterated product, [`IteratedProd`](https://taucetiproject.org/docs/TauCeti/Data/IteratedProd.html#TauCeti.IteratedProd), rather than the README's `zigZagFamilyVertex`. What the layers still lack is their Examples sections. Of the README's checks, only the complete-graph value [`λ(Kₙ) = 1/(n − 1)`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/SimpleGraph.html#TauCeti.secondEigenvalue_eq_inv_of_adjCount_eq_adjMatrix_top) appears in the tree.

## The frontier

- **The zig-zag bound is attained** — the README's `K₅ ⓩ K₄`, with the labellings of 1.1, has `λ = (1 + √10)/9 = f(1/4, 1/3)`. A formal computation would show the first bound is sharp. It needs explicit rotation maps for `K₅` and `K₄` and the 20-vertex spectrum.
- **The printed replacement bound fails** — the replacement product of the two-vertex complete graph with loops with itself has `λ³ = (7 + 5√2)/27`, which exceeds the printed `4/27`. Formalizing this would record why the orientation was corrected.
- **Remaining worked examples** — cycles (`λ(C₅) = cos(π/5)`, `λ(C₄) = 1`), the Petersen graph (`λ = 2/3`), `K₃ ⊗ C₅`, and the degenerate family at `d = 1`.
- **A concrete base graph** — the family still assumes an `H` with `λ(H) ≤ 1/4` on `d⁴` vertices. The README puts the affine-plane graphs of Reingold–Vadhan–Wigderson §5, and every concrete base graph, outside this roadmap's scope, so the family stays conditional here.
