<!--tauceti-status:v1 {"roadmap":"QDifferenceIsomonodromy","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"σ = id; §0.2a comparison with modified q-connections; local-frame matrix presentations over general rings; singular support under r-shift reversal","state":"partial"},{"id":"Layer 1","remaining":"§1.1 determinant/pullback comparisons; assembled §1.5 (zero move, degree change, inverses); §1.6 descent; §1.7 markings; §1.8","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"slope filtration (§3.2) and its converse, tensor/dual slope rules, cohomology and Laurent models for all pure modules, §§3.7–3.11","state":"partial"},{"id":"Layer 4","remaining":"representability (§4.2), realizing every Stokes class (§4.5), rational slopes (§4.6), quotient stack (§4.7)","state":"partial"},{"id":"Layer 5","remaining":"Laurent models for mixed modules (§5.1), full Birkhoff factorization (§5.2), §§5.3–5.4 and 5.6–5.9","state":"partial"},{"id":"Layer 6","remaining":"transport via §5.4 (§6.1), arbitrary-slope connection-matrix test (§6.4), uniform pole bounds (§6.6) feeding §6.7, §6.8","state":"partial"},{"id":"Layer 7","remaining":"Zariski-open domain of iterates on finite time ranges and path independence (§7.3), q-Schlesinger equations (§7.4), §7.5","state":"partial"}],"readme_sha":"d9b47b20ca33530d60f1831d4b7e60f5000f4761dce9d83c924eaf235ef9a5c4","roadmap":"QDifferenceIsomonodromy","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: QDifferenceIsomonodromy

This file documents the status of the QDifferenceIsomonodromy roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, the regular singular theory, is done, and every other layer is partial. On curves, Layer 1 covers lattices, Smith types, the determinant divisor and regularization along orbits, and its generic fibre is now monoidal and compatible with duals. No declarations were found for §§5.3–5.4, the ascending filtrations of §§3.9–3.11 and §§5.7–5.9, the slope filtration, or the rational-slope and stack parts of Layer 4.

### Named results

- **Regular singular modules are constant systems.** For `‖q‖ < 1`, constant systems with Laurent-polynomial intertwiners are [equivalent to the regular singular category](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/RegularSingular/Constant/Equivalence.html#TauCeti.ConstantDifferenceSystem.isEquivalence_toRegularSingular), and the equivalence is braided monoidal.
- **Stokes classes detect analytic equivalence.** Integral-slope systems with the same graded model have equal q-Stokes classes exactly when a holomorphic unitriangular gauge on `ℂˣ` relates them ([`stokesClass_eq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/Torsor.html#TauCeti.stokesClass_eq_iff)).
- **Connection matrices detect rational gauge equivalence.** Two systems regular singular at `0` and `∞` have the same Birkhoff connection matrix exactly when a rational horizontal gauge relates them ([`BirkhoffEndpointData.connectionMatrix_eq_iff_exists_gauge`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/ConnectionMatrix/Gauge.html#TauCeti.RiemannSurface.MeromorphicFunction.BirkhoffEndpointData.connectionMatrix_eq_iff_exists_gauge)).
- **Degree of the determinant divisor.** On a proper integral curve, the determinant divisor of a rational bundle isomorphism [has degree equal to the change in bundle degree](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/LocalLattice/Degree.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.relativeDegree_determinantDivisor). For a difference connection whose shift is defined over the base field, it [has degree zero](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/DeterminantDivisor.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.relativeDegree_determinantDivisor_connectionIso).
- **Discrete Schlesinger steps commute.** For separated orbits, `T_j T_i X = T_i T_j X` whenever both orders are admissible ([`Units.schlesingerStep_comm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/LinearFactor/Twisted/Commute.html#Units.schlesingerStep_comm)).

### Notable definitions and infrastructure

- **The monoidal generic fibre.** Rational difference connections form a monoidal category, and the generic fibre [is a monoidal equivalence](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/Tensor.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.instMonoidalWithRationalHomFullSubcategoryFrobeniusModuleCatCarrierFunctionFieldHomFunctionFieldMapHomSchemeIsFiniteProjectiveFunctorGenericFiberEquivalence) onto finite projective difference modules over `k(X)`. Under it the [dual connection](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/Dual.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.dual) goes to the dual module.
- **The determinant divisor of a rational bundle map** has [lattice indices as its coefficients](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/LocalLattice/DeterminantDivisor.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.determinantDivisor). It is additive and compatible with pullback, its class depends only on the two bundles, and a gauge [shifts it by a difference of translates](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/DeterminantDivisor.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.determinantDivisor_modify).
- **The singular support of a rational difference connection** is [where the two local lattices differ](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/SingularSupport.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.singularSupport), and it is finite on curves. Any finite set containing no complete orbit [can be regularized](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/Regularization.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.exists_regularizesOn).

### Roadmap coverage

- **Layer 2** is done.
- **Layer 0** is partial. It lacks the `σ = id` case, the direct §0.2a comparison with modified q-connections, local-frame presentations over general rings, and the singular support under `r`-shift reversal.
- **Layer 1** is partial.
  - §1.1 has the quasi-inverse from bases and the tensor and dual comparisons, but not determinant or pullback.
  - §§1.2–1.4 are in place on curves, including the comparison with completed lattices, apart from the dual rule for Smith types.
  - §1.5 has its local pieces and the degree change by length index, but not the assembled statement.
  - §1.6 has relative connections, enlargement independent of the common divisor, base change and the Laurent-family check, but not descent.
  - §1.7 has the meromorphic category with base change and the regular-extension criterion, but not markings or decorated groupoids. §1.8 has only finite-jet preliminaries.
- **Layer 3** is partial. It has slopes, pure normal forms, Galois descent, integral-slope cohomology, and Laurent models when the orbit operator has a constant matrix. It lacks the slope filtration, the tensor and dual slope rules, and §§3.7–3.11.
- **Layers 4–7** are partial.
  - Layer 4 has §4.1 and, for integral slopes, the Birkhoff–Guenther normal form and §§4.3–4.4.
  - Layer 5 has §5.5, the extension of maps from §5.1, and a weak annulus factorization.
  - Layer 6 has §§6.2–6.3, §6.5, the core of §6.7, and §6.4 for regular singular systems.
  - Layer 7 has §§7.1–7.2, the forward and backward steps with their inverses and the full-period twist, and pairwise commutation.

## The frontier

- **Elementary modifications (§1.5).** The degree count is now available. What remains is to produce the diagonal frame from the kernel-lift modification, then state the zero move to `a/q`, the determinant ratio, the degree change by one and the inverse changes.
- **Generic-fibre comparisons (§1.1).** The determinant and pullback comparisons are still missing.
- **Schlesinger iterates on finite time ranges (§§7.3–7.4).** With commutation and the commuting gauge square in hand, the Zariski-open domain of iterates and path independence over `ℤ^d` remain. The q-Schlesinger equations for the right factors `Bᵢ(k)` come after them.
- **The slope filtration of modules (§3.2).** Operators factor at non-slope thresholds, but the unique filtration with pure quotients is not built. The converse "regular singular implies all slopes zero" is also missing.
- **Connection data of rational modules (§5.4).** Nothing has landed. §6.4 for arbitrary slopes and §5.7 depend on it.
