<!--tauceti-status:v1 {"roadmap":"GradedPosetsAndGeometricLattices","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 partition lattice, §1.3 rank-generating functions, subspace grading of §1.4, and §1.5 sums, ordinal sums and duals","state":"partial"},{"id":"Layer 2","remaining":"rank criteria, relative complements, geometric lattices and simple matroids, Rota's strict sign, linear/affine and complete graphic matroids","state":"untouched"},{"id":"Layer 3","remaining":"finite lower sets J_f(P), Birkhoff representation for finitary lattices, Young's lattice, counts of order-preserving maps and linear extensions","state":"untouched"}],"readme_sha":"b529fa215f79d861525d3cfe52f65a3db0d0160a50ad8b9194709847bbaa597f","roadmap":"GradedPosetsAndGeometricLattices","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: GradedPosetsAndGeometricLattices

This file documents the status of the GradedPosetsAndGeometricLattices roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundation of Layer 1 is done: §1.1 has landed in full, and in several places it is more general than the roadmap asks. It covers gradings from covers, their uniqueness, interval lengths, and the maximal-chain characterizations. The rest of Layer 1 is mostly open: the partition lattice, rank-generating functions, the subspace grading, and sums, ordinal sums and duals. Layers 2 (finite and geometric lattices) and 3 (distributive lattices) have not begun.

### Named results

- **Ranks come from covers** — in a strongly coatomic order, for instance one with finite principal ideals, a function to `ℕ` that vanishes on minimal elements and rises by one along every cover is a grading ([`GradeMinOrder.ofCovBy`](https://taucetiproject.org/docs/TauCeti/Order/Grade.html#GradeMinOrder.ofCovBy), with [`GradeMinOrder.grade_ofCovBy`](https://taucetiproject.org/docs/TauCeti/Order/Grade.html#GradeMinOrder.grade_ofCovBy)).
- **Uniqueness of gradings** — the grade of an element is its height ([`TauCeti.grade_eq_height`](https://taucetiproject.org/docs/TauCeti/Order/Grade/Height.html#TauCeti.grade_eq_height)), so an order has at most one grading by `ℕ` with minimal elements in grade zero.
- **The Jordan–Dedekind chain condition** — in any poset graded by `ℕ`, every maximal chain of `[a, b]` has `ρ(b) − ρ(a) + 1` elements ([`IsMaxChain.ncard_eq_of_Icc`](https://taucetiproject.org/docs/TauCeti/Order/Grade/MaxChain.html#IsMaxChain.ncard_eq_of_Icc)), and the length of `[a, b]` is `ρ(b) − ρ(a)` ([`TauCeti.krullDim_Icc_eq_grade_sub_grade`](https://taucetiproject.org/docs/TauCeti/Order/Grade/Height.html#TauCeti.krullDim_Icc_eq_grade_sub_grade)).
- **Graded means equal chain lengths** — a poset with finite principal ideals is graded exactly when, below each element, all maximal chains have the same size ([`TauCeti.nonempty_gradeMinOrder_iff`](https://taucetiproject.org/docs/TauCeti/Order/Grade/MaxChain.html#TauCeti.nonempty_gradeMinOrder_iff)). A nonempty poset with well-founded `>` is graded of rank `n` exactly when all its maximal chains have `n + 1` elements ([`TauCeti.forall_isMaxChain_ncard_eq_iff`](https://taucetiproject.org/docs/TauCeti/Order/Grade/MaxChain.html#TauCeti.forall_isMaxChain_ncard_eq_iff)).
- **Maximal chains as chains of full length** — in a bounded graded poset, the maximal chains are the chains with `ρ(⊤) + 1` elements through `⊥` and `⊤` ([`Finset.isMaxChain_iff_card_eq_grade_top_add_one`](https://taucetiproject.org/docs/TauCeti/Order/Grade/MaxChain.html#Finset.isMaxChain_iff_card_eq_grade_top_add_one)). So the chain count `c_n(⊥, ⊤)` counts maximal chains, with no separate count needed.

### Notable definitions and infrastructure

- **Inherited gradings** — order-connected sets, in particular intervals and principal ideals and filters, inherit the ambient grading ([`Set.OrdConnected.instGradeOrder`](https://taucetiproject.org/docs/TauCeti/Order/Interval/Set/OrdConnected.html#Set.OrdConnected.instGradeOrder)). This lets interval statements reuse the global ones.
- **Saturated chains** — a finite chain from `a` to `b` is maximal in `[a, b]` exactly when consecutive elements are covers ([`IsChain.isMaxChain_Icc_iff_covBy`](https://taucetiproject.org/docs/TauCeti/Order/Chain/Maximal.html#IsChain.isMaxChain_Icc_iff_covBy)), and graded orders are catenary ([`GradeOrder.isCatenary`](https://taucetiproject.org/docs/TauCeti/Order/Grade/Height.html#GradeOrder.isCatenary)).
- **The cardinality grading of lower sets** — owned by MobiusFunctionsOfLattices, it is already in the tree ([`LowerSet.instGradeMinOrderNat`](https://taucetiproject.org/docs/TauCeti/Order/UpperLower/Grade.html#LowerSet.instGradeMinOrderNat)). Covers there add one element ([`LowerSet.covBy_iff_exists_insert`](https://taucetiproject.org/docs/TauCeti/Order/UpperLower/Grade.html#LowerSet.covBy_iff_exists_insert)). Together they supply the lower-set half of §1.4 apart from its rank-generating function.

### Roadmap coverage

Layer 1 is partial. §1.1 is done. §1.4 has the covers and cardinality grading of lower-set lattices, but not the grading of subspace lattices or either rank-generating function. §1.2 (the lattice structure on `Finpartition`, its isomorphism with `Setoid`, covers, grading and intervals), §1.3 (`rankGenFun` and its values) and §1.5 (sums, ordinal sums, duals) have nothing in the tree. Layers 2 and 3 are untouched. A search finds no rank criteria for semimodularity, relative complements, atomisticity of flats, representation by simple matroids, the strict Möbius sign theorem, linear or affine matroids, finite lower sets `J_f(P)` or linear-extension counts. The supplier pieces Layer 2 needs from MatroidKazhdanLusztigPolynomials are present: the graded, upper semimodular lattice of flats ([`Matroid.Flat.instIsUpperModularLattice`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Flat/Lattice.html#Matroid.Flat.instIsUpperModularLattice)) and its braid-matroid partition comparison.

## The frontier

- **The partition lattice (§1.2)** — the bounded lattice on `Finpartition s` with its join description, the order isomorphism with `Setoid s`, covers as merges of two blocks, and the grading `#s − #parts`. With §1.1 in place, the grading reduces to the cover description.
- **Rank-generating functions (§1.3)** — define `rankGenFun` for finite graded posets and prove product, invariance and the values for `Fin n`, `Finset α` and `Π_n`. The `Π_n` value needs §1.2 and the Stirling count from ExponentialFormulaAndLabelledStructures.
- **Subspace lattices, sums and duals (§§1.4–1.5)** — the `finrank` grading of `Submodule K V` and its Gaussian rank-generating function, and gradings of disjoint sums, ordinal sums and duals.
- **Rank criteria for semimodularity (§2.1)** — finite semilattices as lattices, the grading of finite upper semimodular lattices, and the inequality and equality criteria. This rests only on §1.1, which is now done.
- **Geometric lattices (§§2.2–2.3)** — relative complements, atomisticity of the lattice of flats, representation by simple matroids, and Rota's strict sign theorem. The theorem depends on the coatom recurrence and sign theorem of MobiusFunctionsOfLattices.
