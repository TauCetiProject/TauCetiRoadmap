<!--tauceti-status:v1 {"roadmap":"GalerkinMethodsAndLagrangeFiniteElements","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"not in the record: the inscribed-ball star-convexity statement (ball_subset_and_starConvex) and bijectivity of the cell map","state":"partial"},{"id":"Layer 3","remaining":"the Ciarlet-element lemmas of 3.1 (counting criterion, duality, projection) are not established in this record","state":"partial"},{"id":"Layer 4","remaining":"conformity stated for lagrangeSpace itself, the W1p and W1p0 submodules, the W1p0 converse via traces, additivity of integrals over cells","state":"partial"},{"id":"Layer 5","remaining":"nodal and global interpolation error, the Scott-Zhang operator, the discrete trace inequality and the global inverse estimate","state":"partial"},{"id":"Layer 6","remaining":"existence and Cea in 6.1 not shown here; convergence and energy rates of 6.2; the h-rate Aubin-Nitsche bound and the L2 rate","state":"partial"}],"readme_sha":"31ad6194d547067bd44b122f18f973a0fd112318bdef7c371aa07d89be099358","roadmap":"GalerkinMethodsAndLagrangeFiniteElements","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: GalerkinMethodsAndLagrangeFiniteElements

This file documents the status of the GalerkinMethodsAndLagrangeFiniteElements roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The discrete side is largely built: the Lagrange element, the global Lagrange space with its unisolvence, and shape-regular mesh geometry. Approximation is only beginning. Affine scaling and a local inverse estimate are in place, but nodal interpolation error, the Scott–Zhang operator and the energy-norm rates have not begun. The record does not show the state of the abstract Galerkin theory of Layer 1.

### Named results

- **Unisolvence of the Lagrange element**: on a spanning simplex, a polynomial of degree at most `k` is determined by its values at the Lagrange nodes, and any values can be prescribed. As a consequence, [every function has exactly one Lagrange interpolant](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Element.html#Affine.Simplex.existsUnique_isLagrangeInterpolant). ([`isUnisolvent_lagrangeElement`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Element.html#Affine.Simplex.isUnisolvent_lagrangeElement))
- **Global unisolvence**: at positive degree, evaluation at the global nodes is a bijection on the continuous piecewise polynomials of a mesh. Hence the [dimension of the space](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Space.html#TauCeti.SimplicialMesh.finrank_lagrangeSpace) is the number of distinct global nodes. ([`isUnisolvent_lagrangeGlobalElement`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Space.html#TauCeti.SimplicialMesh.isUnisolvent_lagrangeGlobalElement))
- **Conformity in `W^{1,p}`**: a function Lipschitz on each closed cell of a mesh is a `W^{1,p}` function on the open mesh domain for every `1 ≤ p ≤ ∞`, and its weak gradient is its classical gradient. ([`exists_W1p_of_lipschitzOnWith`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Conformity.html#TauCeti.SimplicialMesh.exists_W1p_of_lipschitzOnWith))
- **Neighbouring cells have comparable diameters**: in dimension at least two, on a shape-regular mesh with connected stars, two cells that meet have diameters within a factor depending only on `σ` and `d`. ([`cellDiam_le_pow_mul_cellDiam_of_inter_nonempty`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/ShapeRegularity.html#TauCeti.SimplicialMesh.cellDiam_le_pow_mul_cellDiam_of_inter_nonempty))
- **The Aubin–Nitsche estimate for the Dirichlet problem**: under `H²` regularity of the adjoint problem, it bounds the `L²` error of a Galerkin solution in a general subspace. ([`norm_value_sub_le_of_hasAdjointH2Regularity`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/DirichletProblem.html#TauCeti.IsGalerkinSolution.norm_value_sub_le_of_hasAdjointH2Regularity))

### Notable definitions and infrastructure

- **The Lagrange space** of a mesh holds the functions that vanish off the mesh and agree with a polynomial of degree at most `k` on each closed cell. It is the trial space for Layers 5 and 6. ([`lagrangeSpace`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Lagrange/Space.html#TauCeti.SimplicialMesh.lagrangeSpace))
- **The cell Jacobian** is the linear part of the map from the reference simplex. It comes with bounds on its norm, its inverse and its determinant in terms of `h_K` and `ρ_K`, and with the `Lᵖ` change of variables. Interpolation estimates transfer through it. ([`cellJacobian`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/AffineScaling.html#Affine.Simplex.cellJacobian))
- **Adjoint `H²` regularity** is a named hypothesis with an explicit constant. It isolates the elliptic regularity that no roadmap yet proves for polyhedral domains. ([`HasAdjointH2Regularity`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/Galerkin/DirichletProblem.html#TauCeti.HasAdjointH2Regularity))

### Roadmap coverage

**Layer 2**
- Proved: the cell map onto the reference simplex, `0 < h_K` and `ρ_K ≤ h_K`, the interior of the closed cell, bounded overlap and neighbouring cells.
- Not in the record: inscribed-ball star-convexity and bijectivity of the cell map.

**Layer 3**
- 3.2 is complete: unisolvence, the unique interpolant, affine equivalence and face unisolvence.
- 3.1: the Ciarlet framework is in use; its counting, duality and projection lemmas are not in this record.

**Layer 4**
- Finite dimension and global unisolvence are done.
- Conformity is proved for piecewise-Lipschitz functions. It is not yet stated for the Lagrange space itself.
- Missing: the `W^{1,p}` submodules, the `W^{1,p}_0` converse and additivity of integrals over cells.

**Layer 5**
- Partial: affine scaling and a local inverse estimate.
- Missing: nodal and global interpolation error, Scott–Zhang, the discrete trace inequality and the global inverse estimate.

**Layer 6**
- Partial: Aubin–Nitsche in an abstract subspace; existence and Céa (6.1) are not in this record.
- Untouched: energy-norm convergence and rates, the `h`-rate form of Aubin–Nitsche and the `L²` rate.

**Layer 1**
- Unassessed.

## The frontier

- **Nodal interpolation error (5.1)**: the local and global estimates `|f − q|_{m,p} ≤ C h_K^{r−m} |u|_{r,p}` on shape-regular cells. The affine scaling is ready. The step needs the Bramble–Hilbert lemma and Sobolev point evaluation from SobolevPolynomialApproximation §§4.1 and 5.1.
- **Conformity of the Lagrange space (4.2)**: combine the piecewise-Lipschitz result with [the Lipschitz bound for piecewise-smooth functions](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteElement/Conformity.html#TauCeti.SimplicialMesh.exists_lipschitzOnWith_of_contDiffOn) to state membership in `W^{1,p}` and `W^{1,p}_0` for the Lagrange space itself. The `W^{1,p}_0` converse needs the trace of PDE §1.6.
- **The Scott–Zhang operator (5.2)**: bounded overlap and comparable neighbouring diameters, the two mesh facts its summation needs, are now proved. It still needs face averages against Hausdorff measure and the estimates of 5.1.
- **Rates for the Dirichlet problem (6.2, 6.3)**: energy-norm convergence and the `h^s` rate via Céa and Scott–Zhang. Feeding Scott–Zhang into the existing Aubin–Nitsche estimate then gives the `L²` rate `h^{s+1}`.
- **Layer 1 and the rest of 5.3**: the abstract Galerkin theory (Banach–Nečas–Babuška, Fortin, Céa, the Strang lemmas) needs auditing against earlier work. The discrete trace inequality and the global inverse estimate are not started.
