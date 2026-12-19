<!--tauceti-status:v1 {"roadmap":"ExpanderConstructions","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: card_mul_secondEigenvalue_eq, comparing d·λ with the simple-graph adjacency eigenvalues |λ₂| and |λₙ|","state":"partial"},{"id":"Layer 2","remaining":"2.2: rotationTensor, its Kronecker-product normAdj, and λ(R ⊗ S) = max(λ(R), λ(S))","state":"partial"},{"id":"Layer 3","remaining":"3.2: the replacement product and the bound λ(R ⓡ S)³ ≤ p f(λ(R), λ(S)) + (1 − p)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"92f8cd5bc11b8ae2bf5e068cf4f9a127991d6df13fcdf2ca4595fc9f415f53a0","roadmap":"ExpanderConstructions","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: ExpanderConstructions

This file documents the status of the ExpanderConstructions roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The zig-zag theorem, the roadmap's central result, is proved in all three of its forms, along with the power theorem and the full spectral description of `λ`. Layers 1 to 3 each lack one section: the comparison with simple graphs, tensor products and the replacement product. Layer 4, the explicit expander family, has not begun, although everything it uses is now in place.

### Named results

- **The zig-zag theorem** — for involutive rotation maps `R` and `S`, `λ(R ⓩ S) ≤ f(λ(R), λ(S))`, where `f(a, b)` is the larger root of `x² = (1 − b²) a x + b²`. Involutivity is the only hypothesis (Reingold–Vadhan–Wigderson, Theorem 4.3; [`secondEigenvalue_zigZag_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag.html#TauCeti.secondEigenvalue_zigZag_le); https://git.taucetiproject.org/taucetiproject/tauceti/pulls/13316).
- **The additive and spectral-gap forms of the zig-zag theorem** — `λ(R ⓩ S) ≤ λ(R) + λ(S)`, which is the form the expander family uses, and `λ(R ⓩ S) ≤ 1 − (1 − λ(S)²)(1 − λ(R))/2`, so the product of two graphs with `λ < 1` has `λ < 1` ([`secondEigenvalue_zigZag_le_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag.html#TauCeti.secondEigenvalue_zigZag_le_add), [`secondEigenvalue_zigZag_le_one_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag.html#TauCeti.secondEigenvalue_zigZag_le_one_sub)).
- **The power theorem** — for an involutive rotation map and `t ≥ 1`, `λ(Rᵗ) = λ(R)ᵗ`, an equality where Reingold–Vadhan–Wigderson state only an upper bound ([`secondEigenvalue_rotationPower`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Power.html#TauCeti.secondEigenvalue_rotationPower)).
- **The spectral parameter as an eigenvalue** — with at least two vertices, `λ` of an involution is the largest absolute value of an eigenvalue of the normalized adjacency matrix on the vectors orthogonal to the constants ([`isGreatest_secondEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Spectral.html#TauCeti.isGreatest_secondEigenvalue)).
- **Realization of regular multigraphs** — every symmetric natural-number matrix whose rows all sum to the number of ports is the adjacency count of an involutive rotation map ([`exists_involutive_adjCount_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Basic.html#TauCeti.exists_involutive_adjCount_eq)).

### Notable definitions and infrastructure

- **The zig-zag product** [`zigZag`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag.html#TauCeti.zigZag) is involutive when its factors are. Its normalized adjacency matrix [factors as `B Ã B`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag.html#Equiv.Perm.normAdj_zigZag), with `B` averaging inside each cloud and `Ã` the permutation matrix of the large graph. Together with the compression formula, this identity reduces the theorem to linear algebra.
- **The spectral parameter** [`secondEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Spectral.html#TauCeti.secondEigenvalue) satisfies `0 ≤ λ ≤ 1`. It bounds both the quadratic form and the [operator norm](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Spectral.html#TauCeti.norm_toLp_normAdj_mulVec_le) on zero-sum vectors, and [depends only on the adjacency counts](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Spectral.html#TauCeti.secondEigenvalue_eq_of_adjCount_eq), even across different port types. That last fact is what renaming ports in Layer 4 will need.
- **The zig-zag function** [`zigZagBound`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag.html#TauCeti.zigZagBound) is described as a [larger root](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/ZigZag.html#TauCeti.le_zigZagBound_of_sq_le). Its monotonicity in both variables and its boundary values are proved, which lets exact parameters be replaced by upper bounds.

### Roadmap coverage

Layer 1 is partial: rotation maps, adjacency counts, the realization theorem and the compression formula (1.1) are done, and so is the whole spectral API of 1.2. The comparison of `d λ` with the simple-graph eigenvalues `|λ₂|` and `|λₙ|` (1.3) has not landed. Layer 2 is partial: powers (2.1) are done, including `normAdj (Rᵗ) = Mᵗ` and `λ(Rᵗ) = λ(R)ᵗ`, while tensor products (2.2) are untouched. Layer 3 is partial: the zig-zag product and all three bounds of 3.1 are done, and the replacement product (3.2) is untouched. Layer 4 is untouched. None of the worked examples from the README's Checks, such as `K₅ ⓩ K₄` attaining the zig-zag bound, are in the tree.

## The frontier

- **The explicit expander family (4.1)** — define `relabelPorts`, the vertex types `zigZagFamilyVertex` and `zigZagFamily`, then prove `zigZagFamily_spec` by induction. Its inputs, the power theorem and the additive zig-zag bound, are both proved, and adjacency-count invariance of `λ` handles the port renaming. The base graph `H` stays a hypothesis, as the README intends.
- **Tensor products (2.2)** — define `rotationTensor`, identify its normalized matrix as a Kronecker product, and prove `λ(R ⊗ S) = max(λ(R), λ(S))` for nonempty vertex and port sets. The eigenvalue description from 1.2 is available.
- **The replacement product (3.2)** — define `replacement` and prove `λ(R ⓡ S)³ ≤ p f(λ(R), λ(S)) + (1 − p)` with `p = D²/(D + 1)³`. Both prerequisites, 2.1 and 3.1, are done. The README notes that the bound as printed in the source has `p` and `1 − p` exchanged and is false in that orientation.
- **Simple graphs (1.3)** — prove `card_mul_secondEigenvalue_eq` from the eigenvalue characterization and Tau Ceti's sorted-eigenbasis lemma [`LinearMap.IsSymmetric.eigenvalues_eq_of_eigenbasis`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Spectrum.html#LinearMap.IsSymmetric.eigenvalues_eq_of_eigenbasis). Nothing else in the roadmap depends on it.
- **Worked examples** — complete graphs, cycles and the `K₅ ⓩ K₄` instance that attains `f(1/4, 1/3) = (1 + √10)/9` would test the definitions against the README's Checks.
