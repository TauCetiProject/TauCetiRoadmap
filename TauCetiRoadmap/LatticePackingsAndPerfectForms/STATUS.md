<!--tauceti-status:v1 {"roadmap":"LatticePackingsAndPerfectForms","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"block sums and dual forms (0.5), the block-sum FormSpace isometry (0.3), and the real-model comparison 0.4","state":"partial"},{"id":"Layer 1","remaining":"orthogonal-sum law in 1.1, GoN packing-radius identification in 1.4; 1.2, 1.3, 1.5-1.9: identification, S-plus, Hermite invariant, Minkowski and Hermite bounds, reduction","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"3eab1f07d995500f17d39884c2ef570e1c57ed743c8f2384f3837d8f80dda978","roadmap":"LatticePackingsAndPerfectForms","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: LatticePackingsAndPerfectForms

This file documents the status of the LatticePackingsAndPerfectForms roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations and the first half of Layer 1 are in place: forms, similarity, the dictionary with Tau Ceti's lattices, the metric space of a form, the minimum and minimal vectors, and now the packing radius and density with `Δ ≤ 1`. Layer 0 still lacks block sums, dual forms and the real-model comparison, and Layer 1 has nothing from the Hermite invariant onward. None of the four main results (Voronoi's theorem, the Hermite-constant table, Venkov's theorem, the 15 and 290 theorems) has begun, and Layers 2 to 7 are untouched.

### Named results

- **The density of a lattice packing is at most one** — the open balls of radius `√(min A)/2` about the lattice points are disjoint and, in positive rank, fill exactly the fraction `Δ(A)` of a fundamental domain, so `Δ(A) ≤ 1` ([`density_le_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Density.html#TauCeti.PosDefForm.density_le_one), [`measureReal_iUnion_ball_packingRadius_inter_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Density.html#TauCeti.PosDefForm.measureReal_iUnion_ball_packingRadius_inter_div)).
- **Isometry classification by Gram forms** — two positive definite integral lattices are isometric exactly when their Gram forms are integrally congruent ([`nonempty_isometry_iff_exists_gramForm_eq_actGL`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Gram.html#TauCeti.IntegralLattice.nonempty_isometry_iff_exists_gramForm_eq_actGL)).
- **Uniqueness of the primitive representative** — every integral similarity class of positive rank contains a primitive form, unique up to `GL_n(ℤ)`-congruence ([`IsPrimitiveForm.exists_actGL_eq_of_similar`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Basic.html#TauCeti.PosDefForm.IsPrimitiveForm.exists_actGL_eq_of_similar)).
- **The covolume of `ℤⁿ` under a form** — in the inner product `xᵀAy`, `ℤⁿ` has covolume `√(det A)`, the link between determinants and densities ([`covolume_stdLattice`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/FormSpace.html#TauCeti.PosDefForm.covolume_stdLattice)).
- **The minimum is attained** — integer vectors of bounded norm are finite, so in positive rank the minimum is the least value at a nonzero integer vector ([`isLeast_minimum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Minimum.html#TauCeti.PosDefForm.isLeast_minimum)).

### Notable definitions and infrastructure

- **The metric space of a form** — [`FormSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/FormSpace.html#TauCeti.PosDefForm.FormSpace) makes `ℝⁿ` an inner product space with `‖x‖² = xᵀAx` and `ℤⁿ` a `ZLattice`, so Mathlib's lattice and measure theory apply directly to forms.
- **Descent of invariants** — [`descend`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Gram.html#TauCeti.PosDefForm.descend) turns any congruence-invariant function of forms into an isometry invariant of lattices, so each lattice invariant is defined once, on the form side.
- **Packing radius and densities** — [`packingRadius`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Density.html#TauCeti.PosDefForm.packingRadius), [`centerDensity`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Density.html#TauCeti.PosDefForm.centerDensity) and [`density`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Density.html#TauCeti.PosDefForm.density), with their congruence and scaling laws and the unit-ball volumes `ω_8`, `ω_24`, are what the Hermite invariant and the `E₈` and Leech density values will be stated against.

### Roadmap coverage

Layer 0 is partial. 0.1 and 0.2 are done; 0.3 is done except the block-sum isometry `FormSpace (A ⊕ B) ≃ FormSpace A × FormSpace B`; 0.5 now has both scaling laws, including determinant scaling, but no block sums or dual forms; 0.4, the isometry from `FormSpace` of a Gram form onto the Theta Series real model, has not landed. Layer 1 is partial. 1.1 is done apart from the orthogonal-sum law and the normalized half `S⁺`. 1.4 is done apart from identifying the packing radius with the geometry-of-numbers roadmap's lattice packing radius, which has no declaration in the tree yet. 1.2, 1.3 and 1.5 to 1.9 have not begun: no identification with Tau Ceti's `minimum` and `kissingNumber`, no Hermite invariant, no Minkowski or Hermite bound for real forms, no Minkowski reduction. Layers 2 to 7 are untouched: a search of the tree finds no Hermite constant, Voronoi cell of a form, perfect or eutactic forms, spherical designs, universality criteria or tensor products of lattices.

## The frontier

- **The Hermite invariant (1.5)** — define `γ(A) = min A/(det A)^{1/n}`, prove its similarity invariance and `δ(A) = (γ(A)/4)^{n/2}`. The minimum, determinant scaling and center density are all present.
- **Minkowski's and Hermite's bounds for real forms (1.7–1.8)** — Minkowski's convex body theorem in `FormSpace A`, and Hermite's induction with integrality dropped. They are the gateway to Layer 2's Hermite constant and to the rest of the chain to Voronoi's theorem.
- **Identification with Tau Ceti (1.2) and the normalized half (1.3)** — show that `IntegralLattice.minimum` and `kissingNumber` equal the form-side ones for any Gram form, and define `S⁺` with `#S = 2#S⁺`. The dictionary and descent are in place.
- **Block sums and dual forms (0.5, 0.3, 1.1)** — `A ⊕ B` with its `FormSpace` isometry and the orthogonal-sum law for minima and minimal vectors, and the dual form `A⁻¹` with its contragredient law.
- **The real-model comparison (0.4)** — its Theta Series inputs now appear in the tree, among them [`ncard_vectorsOfNorm_ratModel`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/ModelShell.html#ZLattice.ncard_vectorsOfNorm_ratModel), so the isometry and the shell comparison look unblocked.
