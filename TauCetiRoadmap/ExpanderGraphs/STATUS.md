<!--tauceti-status:v1 {"roadmap":"ExpanderGraphs","to_sha":"8e79718bb615237855c8662226bfb51ab981f149","ts":"2026-12-14T18:33:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3 the weighted dictionary: cutWeight_adjMatrix_add_diagonal and cheegerConstant_eq_isoperimetricConstant_div","state":"partial"},{"id":"Layer 2","remaining":"the Cheeger inequality (2.1) and its regular form and spectral characterization of expander families (2.2)","state":"partial"},{"id":"Layer 3","remaining":"needs 2.2 and the IsRamanujan predicate of IharaZetaFunction 5.3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"6.3 the Euler product trunc_iharaZeta","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"8.1 expansion from property (T) and 8.2 the Margulis graphs","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"c4f4dbb2534aac99b7ec29413e8c4ee541dc1b7b951fd830ac57742248f76809","roadmap":"ExpanderGraphs","to_sha":"8e79718bb615237855c8662226bfb51ab981f149"}-->
# Status: ExpanderGraphs

This file documents the status of the ExpanderGraphs roadmap up until `8e79718` (2026-12-14T18:33:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several layers are complete. Coverings and switching (Layer 5) are done in full. So are the isoperimetric constant and expander families, the diameter bound with its corollary for expander families, the counting of prime cycles and the abelian obstruction. Three things are genuinely partial: the Cheeger inequality for simple graphs, the weighted dictionary it rests on, and the Euler product of the Ihara zeta function. Nothing has landed for Ramanujan families, the regular tree, the Lubotzky–Phillips–Sarnak graphs or random graphs.

### Named results

- **No abelian expanders.** For every `k` and `ε > 0`, every Cayley graph of a large enough finite abelian group with at most `k` generators has isoperimetric constant below `ε`. The proof plays the polynomial growth of balls, which gives diameter at least `|G|^{1/d} - 1`, against the logarithmic diameter of expanding graphs ([`exists_forall_isoperimetricConstant_mulCayley_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/Abelian.html#TauCeti.exists_forall_isoperimetricConstant_mulCayley_lt)).
- **Expansion bounds the diameter.** A graph on `n` vertices with maximum degree `D` and `0 < ε ≤ h(G)` has diameter at most `2 log n / log(1 + ε/D)`. The bound holds for all graphs, not only regular ones ([`diam_le_of_le_isoperimetricConstant`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/Diameter.html#SimpleGraph.diam_le_of_le_isoperimetricConstant)). As a consequence, [expander families have logarithmic diameter](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/ExpanderFamily.html#SimpleGraph.IsExpanderFamily.exists_diam_le).
- **Counting prime cycles.** The closed non-backtracking walks of length `m ≥ 1` number `N_m = ∑_{d ∣ m} P_d`, where `P_d` counts the primitive cyclically reduced sequences, and `m ∣ P_m` ([`cyclicallyReducedCount_eq_sum_primitiveCount`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/PrimeCycle.html#SimpleGraph.cyclicallyReducedCount_eq_sum_primitiveCount)).
- **Spectrum containment for coverings.** The characteristic polynomial of the base of a covering divides that of the cover, over every commutative ring ([`IsCovering.charpoly_dvd`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Covering.html#SimpleGraph.Hom.IsCovering.charpoly_dvd)).
- **Switching.** Switching a signing at a vertex gives an isomorphic `2`-lift and the same signed characteristic polynomial ([`twoLift_switchSigning`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Switching.html#SimpleGraph.twoLift_switchSigning)).

### Notable definitions and infrastructure

- **The isoperimetric constant.** It is the infimum of `|∂S|/|S|` over nonempty `S` with `2|S| ≤ n`. Every expansion statement in the roadmap is phrased through it ([`isoperimetricConstant`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric.html#SimpleGraph.isoperimetricConstant)).
- **Expander families.** These are connected `k`-regular graphs whose orders tend to infinity and whose isoperimetric constants are bounded below uniformly. The definition is the target of the spectral characterization 2.2 and of Layer 3 ([`IsExpanderFamily`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Isoperimetric/ExpanderFamily.html#SimpleGraph.IsExpanderFamily)).
- **The second eigenvalue and the nontrivial spectral radius.** These are `θ₂` and `max_{i ≥ 2} |θᵢ|` with their junk conventions, together with the bound `|θ₂| ≤` the radius. They give the spectral side of the Cheeger inequality and of the Ramanujan condition ([`secondAdjEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.secondAdjEigenvalue), [`nontrivialSpectralRadius`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.html#SimpleGraph.nontrivialSpectralRadius)).

### Roadmap coverage

- **Layer 5** is done: coverings in 5.1, and switching in 5.2 with its all-positive and all-negative signings.
- **Layer 1** is partial. Sections 1.1 and 1.2 are done. The weighted dictionary of 1.3 is missing.
- **Layer 2** is partial. Section 2.3 is done, including its expander-family corollary. The Cheeger inequality of 2.1 and its regular and spectral forms in 2.2 are missing.
- **Layer 6** is partial. Sections 6.1 and 6.2 are done, and the Euler product of 6.3 remains.
- **Layer 8** is partial. The abelian obstruction of 8.3 is done. Expansion from property (T) in 8.1 and the Margulis graphs in 8.2 are missing.
- **Layers 3, 4, 7 and 9** are untouched. Layer 3 also needs the `IsRamanujan` predicate, and no declaration in the index provides it.

## The frontier

- **The Euler product (6.3).** Prove `ζ(u) = ∏_{d ≤ M} (1 - u^d)^{-P_d/d}` modulo `u^{M+1}`. The counting identity of 6.2 is in place, and so are the zeta function and the [walk-count form of its logarithm](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Ihara/Zeta.html#SimpleGraph.logOf_iharaZeta). What remains is the formal power-series manipulation.
- **The weighted dictionary (1.3).** Identify the cut weights of `A + diag(c)` with `|∂S|`, and the Cheeger constant of a weight with constant degree `k` with `h/k`. The weighted conductance and Cheeger constant it translates into are already in the library.
- **The Cheeger inequality (2.1, 2.2).** Deduce `ν_{n-1}/2 ≤ h ≤ √(2dν_{n-1})` from the [weighted Cheeger inequality](https://taucetiproject.org/docs/TauCeti/Combinatorics/WeightedGraph/Cheeger.html#TauCeti.WeightedGraph.cheeger_inequality), which is now available. Then derive the regular form and the spectral characterization of expander families. This needs 1.3 and the spectral gap of a constant-degree weight from LaplacianSpectraAndSpanningTrees 6.4.
- **The regular tree (4.1–4.3).** The tree on reduced words, with its uniqueness, its closed-walk count and its `ℓ²` spectrum, has not started. Section 4.1 needs only Mathlib's trees. The [tree numbers](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/TreeWalkCount.html#TauCeti.treeWalkCount) that 4.2 asks for already exist.
- **Property (T) and the Margulis graphs (8.1, 8.2).** The [Kazhdan–Margulis relative property (T)](https://taucetiproject.org/docs/TauCeti/GroupTheory/PropertyT/SpecialLinear.html#TauCeti.relativePropertyT_inl_slTwo) for `(ℤ² ⋊ SL₂(ℤ), ℤ²)` is available. What remains is to turn almost-invariant vectors into a uniform lower bound on the expansion of finite quotients, and to define the Margulis matrices.
