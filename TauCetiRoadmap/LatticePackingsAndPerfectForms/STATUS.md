<!--tauceti-status:v1 {"roadmap":"LatticePackingsAndPerfectForms","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the blockwise U ⊕ U' action (0.5), the block-sum FormSpace isometry (0.3), and the real-model comparison (0.4)","state":"partial"},{"id":"Layer 1","remaining":"1.2, 1.3, 1.6, 1.9; S⁺ in 1.1; GoN packing radius in 1.4; Bergé–Martinet and lattice-side γ in 1.5; γ(A₂) = 2/√3 in 1.8","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"isometry, negation and antipodal laws for designs in 5.1; the moment criterion 5.2 onward, through Venkov's theorem","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"a76da8261dc0471daf6cb0e76acdb610ebd60a51bb995947824d5fbceea11094","roadmap":"LatticePackingsAndPerfectForms","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: LatticePackingsAndPerfectForms

This file documents the status of the LatticePackingsAndPerfectForms roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 1 are largely built. The Hermite invariant now has both of its classical upper bounds, Minkowski's and Hermite's, so the main inputs to the Hermite constant are in place. The main gaps there are the identification with Tau Ceti's own minimum and Minkowski reduction. Of the later layers, only Layer 5 has anything: a definition of spherical designs, from elsewhere in the tree. None of the main results has begun: the Hermite constant, Voronoi's theorem, Venkov's theorem and the 15 and 290 theorems.

### Named results

- **Hermite's inequality for real forms**: every positive definite real form of rank `n ≥ 1` satisfies `min A ≤ (4/3)^{(n−1)/2} (det A)^{1/n}`, proved by Hermite's induction through a Schur complement ([`minimum_le_rpow_mul_det_rpow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Hermite.html#TauCeti.PosDefForm.minimum_le_rpow_mul_det_rpow)).
- **Minkowski's bound for the Hermite invariant**: `γ(A) ≤ (4/π) Γ(n/2 + 1)^{2/n}`, the packing bound `Δ ≤ 1` rewritten ([`hermite_le_minkowski`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Hermite.html#TauCeti.PosDefForm.hermite_le_minkowski)).
- **The density of a lattice packing is at most one**: the open balls of radius `√(min A)/2` about the lattice points are disjoint, and in positive rank they fill exactly the fraction `Δ(A)` of a fundamental domain ([`density_le_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Density.html#TauCeti.PosDefForm.density_le_one)).
- **The dual form is the Gram matrix of the dual lattice**: `x ↦ Ax` is an isometry from `FormSpace A` to `FormSpace A⁻¹` carrying the dual lattice of `ℤⁿ` onto `ℤⁿ` ([`map_dual_stdLattice_dualIsometry`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Dual.html#TauCeti.PosDefForm.map_dual_stdLattice_dualIsometry)).
- **Isometry classification by Gram forms**: two positive definite integral lattices are isometric exactly when their Gram forms are integrally congruent ([`nonempty_isometry_iff_exists_gramForm_eq_actGL`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Gram.html#TauCeti.IntegralLattice.nonempty_isometry_iff_exists_gramForm_eq_actGL)).

### Notable definitions and infrastructure

- **The metric space of a form**: [`FormSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/FormSpace.html#TauCeti.PosDefForm.FormSpace) makes `ℝⁿ` an inner product space with `‖x‖² = xᵀAx`, in which `ℤⁿ` is a lattice of covolume `√(det A)`.
- **The Hermite invariant**: [`hermite`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Hermite.html#TauCeti.PosDefForm.hermite) is invariant under similarity and satisfies [`δ = (γ/4)^{n/2}`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/Hermite.html#TauCeti.PosDefForm.centerDensity_eq_rpow).
- **The Schur complement along a minimal vector**: [`schurComplement`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/SchurComplement.html#TauCeti.PosDefForm.schurComplement) satisfies [`det A = A₀₀ · det S`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/SchurComplement.html#TauCeti.PosDefForm.det_eq_mul_det_schurComplement) and [`min S ≥ min A − A₀₀/4`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GeometryOfNumbers/PosDefForm/SchurComplement.html#TauCeti.PosDefForm.minimum_sub_div_four_le_minimum_schurComplement). This is the inductive step of Hermite's argument.

### Roadmap coverage

**Layer 0 is partial.**

- 0.1 and 0.2 are done.
- 0.3 is done except the block-sum isometry `FormSpace (A ⊕ B) ≃ FormSpace A × FormSpace B`.
- 0.5 is done except the blockwise action of `U ⊕ U'`.
- 0.4, the comparison with the Theta Series real model, has not landed.

**Layer 1 is partial.**

- 1.1 is done except the normalized half `S⁺`.
- 1.4 is done except identifying the packing radius with the geometry-of-numbers one, which has no declaration in the tree.
- 1.5 is done except the Bergé–Martinet invariant and the lattice-side `hermite_L`.
- 1.7 is done.
- 1.8 is done except equality at `A₂`. Its bound is stated for the minimum, not as `γ ≤ (4/3)^{(n−1)/2}`.
- 1.2, 1.3, 1.6 and 1.9 have not begun.

**Layer 5 is partial only within 5.1.** The tree has the [polynomial functions of degree at most `t`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/InnerProductSpace.html#TauCeti.polynomialsOfDegreeLE) and [spherical designs](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SphericalDesign.html#TauCeti.IsSphericalDesign) with monotonicity in the degree. Two parts of 5.1 were not found: invariance under isometries and negation, and the upgrade of an antipodal `2k`-design to a `(2k+1)`-design. Nothing from 5.2 onward was found, including the moment criterion and Venkov's theorem.

**Layers 2, 3, 4, 6 and 7 are untouched.** The tree has no Hermite constant, Voronoi cell of a form, perfect or eutactic forms, universality criteria or tensor products of lattices.

## The frontier

- **The Hermite constant (2.1)**: still needed are `γₙ` as a supremum, the bounds `1 ≤ γₙ ≤ (4/3)^{(n−1)/2}` and Mordell's inequality. Both bounds follow from 1.7 and 1.8, and Mordell's inequality can use the dual forms now present.
- **The rank-two value (1.8, 2.3)**: still needed is `γ(A₂) = 2/√3`, which gives `γ₂² = 4/3` with Hermite's bound. Tau Ceti's integral equality [`minimum_typeARootLattice_two_eq_rpow_mul_determinant_rpow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/RootLattice/TypeA/Hermite.html#TauCeti.IntegralLattice.minimum_typeARootLattice_two_eq_rpow_mul_determinant_rpow) would transfer once 1.2 is in place.
- **Identification with Tau Ceti and the rest of 1.5 (1.2, 1.3, 1.5)**: still needed are `IntegralLattice.minimum = min (gramForm hL b)` and the matching statement for the kissing number. Then come `S⁺` and the lattice-side Hermite invariant. The Bergé–Martinet invariant `√(γ(A) γ(A⁻¹))` is unblocked now that dual forms exist.
- **Minkowski reduction for real forms (1.9)**: not begun. Tau Ceti's integral reduction theory is the model, and Layer 2's attainment needs it.
- **The Voronoi cell of a form (3.1)**: not begun. The general [Voronoi cell](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/Voronoi/Cell.html#TauCeti.voronoiCellSet) of a set in an inner product space is in the tree, with convexity and compactness. Still needed: the fundamental-domain property, volume `√(det A)` and Voronoi's criterion.
