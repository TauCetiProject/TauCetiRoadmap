<!--tauceti-status:v1 {"roadmap":"ExpanderConstructions","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: λ ≤ 1, the operator-norm bound and the eigenvalue characterization; 1.3: comparison with simple-graph eigenvalues","state":"partial"},{"id":"Layer 2","remaining":"normAdj of the power is Mᵗ, λ(Rᵗ) = λ(R)ᵗ, and the tensor product with λ(R ⊗ S) = max","state":"partial"},{"id":"Layer 3","remaining":"zig-zag product and theorem; replacement product and its cube bound","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"92f8cd5bc11b8ae2bf5e068cf4f9a127991d6df13fcdf2ca4595fc9f415f53a0","roadmap":"ExpanderConstructions","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: ExpanderConstructions

This file documents the status of the ExpanderConstructions roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations of Layer 1 are in place: rotation maps, their adjacency counts and normalized adjacency matrices, and the realization of symmetric count matrices are proved, and the spectral parameter `λ` is defined with its first bounds. The spectral theory of `λ` and the comparison with simple graphs remain open, Layer 2 has only the definition of powers, and the zig-zag theorem and the explicit family have not begun. This is the first report on this roadmap. Work that landed before it is read off the published documentation, not from an earlier report.

### Named results

- **Realization of regular multigraphs** — every symmetric matrix of natural numbers whose rows all sum to the number of ports is the adjacency count of some involutive rotation map, so every regular multigraph with loops has a rotation map ([`exists_involutive_adjCount_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Basic.html#TauCeti.exists_involutive_adjCount_eq)).
- **The compression formula** — the normalized adjacency matrix acts on a vertex function by lifting it constantly across ports, applying the permutation matrix of the rotation map, and averaging over ports, with no involutivity or nonempty-port hypothesis ([`normAdj_mulVec_eq_compression_permMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Basic.html#Equiv.Perm.normAdj_mulVec_eq_compression_permMatrix)). This is the step of the zig-zag proof that carries the cloud-constant part of a vector down to the large graph.

### Notable definitions and infrastructure

- **The spectral parameter** [`secondEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Spectral.html#TauCeti.secondEigenvalue) is the supremum of the absolute quadratic form over zero-sum vectors of norm at most one. It is known to be nonnegative, to bound that quadratic form, and to admit a [characterization of its upper bounds](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Spectral.html#TauCeti.secondEigenvalue_le_iff), which is the form in which every later product theorem will be stated and proved.
- **The normalized adjacency matrix** [`normAdj`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Basic.html#TauCeti.normAdj) is symmetric for an involution and [doubly stochastic](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Basic.html#TauCeti.normAdj_mem_doublyStochastic) when there are ports. This gives the operator-norm bound behind `λ ≤ 1`, although that bound itself has not been proved.
- **Powers of rotation maps** [`rotationPower`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Power.html#TauCeti.rotationPower) follow a walk port by port and return the arrival ports reversed. It is [involutive](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Power.html#TauCeti.rotationPower_involutive) when the step is, and [sums over walks](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Power.html#TauCeti.sum_rotationPower_fst) iterate one-step sums, which is the combinatorial core of `normAdj (Rᵗ) = Mᵗ`.

### Roadmap coverage

Layer 1 is partial. Section 1.1 is done, including the realization theorem and the compression formula. Section 1.2 has its definition, nonnegativity and the quadratic-form bound, but it lacks `λ ≤ 1`, the bound `‖M x‖ ≤ λ ‖x‖`, the identification of `λ` with the largest absolute eigenvalue on `𝟙^⊥`, and invariance under equal adjacency counts. Section 1.3, the comparison with simple graphs, has not started. Layer 2 is partial: the power of a rotation map is defined and involutive, but the matrix identity for powers and `λ(Rᵗ) = λ(R)ᵗ` are not established, and the tensor product is untouched. Layers 3 and 4 are untouched.

## The frontier

- **The spectral parameter as an eigenvalue (1.2)** — prove `λ ≤ 1` from double stochasticity, prove `‖M x‖ ≤ λ ‖x‖` on zero-sum vectors, and identify `λ` with the largest absolute eigenvalue on `𝟙^⊥` through Mathlib's spectral theorem. Everything downstream depends on this.
- **The power theorem (2.1)** — show that `normAdj` of the power is `Mᵗ`, which the walk-sum identity nearly gives, and then deduce `λ(Rᵗ) = λ(R)ᵗ` for `t ≥ 1` from the eigenvalue description in 1.2.
- **The zig-zag theorem (3.1)** — define the zig-zag product and `zigZagBound`, and prove the three bounds. The compression formula is already available, so the remaining prerequisites are 1.2 and the angle optimization of Reingold–Vadhan–Wigderson §4.2.
- **Tensor products (2.2)** — define the tensor product, identify its normalized matrix as a Kronecker product, and prove `λ(R ⊗ S) = max(λ(R), λ(S))` for nonempty vertex and port sets.
- **Simple graphs (1.3)** — prove that `d λ` is the larger of `|λ₂|` and `|λₙ|`, using Tau Ceti's Courant–Fischer eigenbasis lemma. Nothing else in the roadmap depends on it.
