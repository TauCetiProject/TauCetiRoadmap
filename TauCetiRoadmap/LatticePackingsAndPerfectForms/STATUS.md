<!--tauceti-status:v1 {"roadmap":"LatticePackingsAndPerfectForms","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"dual forms and the U ⊕ U' action (0.5), the block-sum FormSpace isometry (0.3), and the real-model comparison 0.4","state":"partial"},{"id":"Layer 1","remaining":"S-plus in 1.1, GoN packing-radius identification in 1.4; 1.2, 1.3, 1.5-1.9: identification, S-plus, Hermite invariant, Minkowski and Hermite bounds, reduction","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"a76da8261dc0471daf6cb0e76acdb610ebd60a51bb995947824d5fbceea11094","roadmap":"LatticePackingsAndPerfectForms","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: LatticePackingsAndPerfectForms

This file documents the status of the LatticePackingsAndPerfectForms roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations and the first half of Layer 1 are in place. This includes forms, the dictionary with Tau Ceti's lattices, the minimum and minimal vectors, the density bound `Δ ≤ 1`, and now orthogonal sums with their law for minima. Layer 0 still lacks dual forms, the block-sum isometry and the real-model comparison. Layer 1 has nothing from the Hermite invariant onward. None of the four main results (Voronoi's theorem, the Hermite-constant table, Venkov's theorem, the 15 and 290 theorems) has begun, and Layers 2 to 7 are untouched.

### Named results

- **The density of a lattice packing is at most one** — the open balls of radius `√(min A)/2` about the lattice points are disjoint, and in positive rank they fill exactly the fraction `Δ(A)` of a fundamental domain. So `Δ(A) ≤ 1` ([`density_le_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Density.html#TauCeti.PosDefForm.density_le_one)).
- **The minimum of an orthogonal sum** — in positive ranks, `min (A ⊕ B)` is the smaller of `min A` and `min B`. The minimal vectors come from both blocks when the minima agree and from the smaller block alone otherwise ([`minimum_blockSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/BlockSum.html#TauCeti.PosDefForm.minimum_blockSum), [`append_mem_minimalVectors_blockSum_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/BlockSum.html#TauCeti.PosDefForm.append_mem_minimalVectors_blockSum_iff)).
- **Isometry classification by Gram forms** — two positive definite integral lattices are isometric exactly when their Gram forms are integrally congruent ([`nonempty_isometry_iff_exists_gramForm_eq_actGL`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Gram.html#TauCeti.IntegralLattice.nonempty_isometry_iff_exists_gramForm_eq_actGL)).
- **Uniqueness of the primitive representative** — every integral similarity class of positive rank contains a primitive form, which is unique up to `GL_n(ℤ)`-congruence ([`IsPrimitiveForm.exists_actGL_eq_of_similar`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Basic.html#TauCeti.PosDefForm.IsPrimitiveForm.exists_actGL_eq_of_similar)).
- **The covolume of `ℤⁿ` under a form** — in the inner product `xᵀAy`, `ℤⁿ` has covolume `√(det A)`, which is the link between determinants and densities ([`covolume_stdLattice`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/FormSpace.html#TauCeti.PosDefForm.covolume_stdLattice)).

### Notable definitions and infrastructure

- **The metric space of a form** — [`FormSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/FormSpace.html#TauCeti.PosDefForm.FormSpace) makes `ℝⁿ` an inner product space with `‖x‖² = xᵀAx` and makes `ℤⁿ` a `ZLattice`.
- **Descent of invariants** — [`descend`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Gram.html#TauCeti.PosDefForm.descend) turns any congruence-invariant function of forms into an isometry invariant of lattices, so each lattice invariant is defined once, on the form side.
- **Packing radius and densities** — [`packingRadius`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Density.html#TauCeti.PosDefForm.packingRadius), [`centerDensity`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Density.html#TauCeti.PosDefForm.centerDensity) and [`density`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Density.html#TauCeti.PosDefForm.density) come with their congruence and scaling laws and the unit-ball volumes `ω_8` and `ω_24`.

### Roadmap coverage

Layer 0 is partial:

- 0.1 and 0.2 are done.
- 0.3 is done except the block-sum isometry `FormSpace (A ⊕ B) ≃ FormSpace A × FormSpace B`.
- 0.5 has the scaling laws and the block sum with its evaluation, pairing and determinant laws. It lacks the blockwise action of `U ⊕ U'` and the dual form `A⁻¹` with its contragredient law and its link to the dual lattice.
- 0.4, the isometry from `FormSpace` of a Gram form onto the Theta Series real model, has not landed.

Layer 1 is partial:

- 1.1 is done, including the orthogonal-sum law, except the normalized half `S⁺`.
- 1.4 is done except identifying the packing radius with the geometry-of-numbers roadmap's lattice packing radius. A search of the tree finds no such declaration.
- 1.2, 1.3 and 1.5 to 1.9 have not begun.

Layers 2 to 7 are untouched. A search of the tree finds no Hermite constant, no Voronoi cell of a form, no perfect or eutactic forms, no spherical designs, no universality criteria and no tensor products of lattices.

## The frontier

- **The Hermite invariant (1.5)** — define `γ(A) = min A/(det A)^{1/n}` and prove its similarity invariance and `δ(A) = (γ(A)/4)^{n/2}`. The minimum, determinant scaling and center density are all present.
- **Minkowski's and Hermite's bounds for real forms (1.7–1.8)** — Minkowski's bound comes from the convex body theorem in `FormSpace A`. Hermite's bound comes from Hermite's induction with integrality dropped. They open Layer 2.
- **Dual forms and the rest of block sums (0.5, 0.3)** — still needed: the dual form `A⁻¹` with `(U • A)⁻¹ = U⁻ᵀ • A⁻¹` and its isometry onto the dual lattice, the action of `U ⊕ U'`, and the `FormSpace` product isometry.
- **Identification with Tau Ceti (1.2) and the normalized half (1.3)** — show that `IntegralLattice.minimum` and `kissingNumber` equal the form-side ones for any Gram form, and define `S⁺` with `#S = 2#S⁺`.
- **The real-model comparison (0.4)** — the Theta Series inputs it needs are in the tree, among them [`ncard_vectorsOfNorm_ratModel`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/ModelShell.html#ZLattice.ncard_vectorsOfNorm_ratModel), so the isometry and the shell comparison look unblocked.
