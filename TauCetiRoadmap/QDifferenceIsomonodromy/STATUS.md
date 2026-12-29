<!--tauceti-status:v1 {"roadmap":"QDifferenceIsomonodromy","to_sha":"4deea3d41f597524d7b6cdd6b61674423567a762","ts":"2026-12-27T22:52:40Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"σ = id; §0.2a comparison with modified q-connections; local-frame matrix presentations over general rings; singular support under r-shift reversal","state":"partial"},{"id":"Layer 1","remaining":"§1.1 tensor/dual/pullback comparisons; assembled §1.5 (zero move, degree change, inverses); §1.6 descent; §§1.7–1.8","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"slope filtration (§3.2) and its converse, tensor/dual slope rules, cohomology and Laurent models for all pure modules, §§3.7–3.11","state":"partial"},{"id":"Layer 4","remaining":"representability (§4.2), realizing every Stokes class (§4.5), rational slopes (§4.6), quotient stack (§4.7)","state":"partial"},{"id":"Layer 5","remaining":"Laurent models for mixed modules (§5.1), full Birkhoff factorization (§5.2), §§5.3–5.4 and 5.6–5.9","state":"partial"},{"id":"Layer 6","remaining":"transport via §5.4 (§6.1), arbitrary-slope connection-matrix test (§6.4), uniform pole bounds (§6.6) feeding §6.7, §6.8","state":"partial"},{"id":"Layer 7","remaining":"iterates on finite time ranges and path independence (§7.3), q-Schlesinger equations (§7.4), §7.5","state":"partial"}],"readme_sha":"d9b47b20ca33530d60f1831d4b7e60f5000f4761dce9d83c924eaf235ef9a5c4","roadmap":"QDifferenceIsomonodromy","to_sha":"4deea3d41f597524d7b6cdd6b61674423567a762"}-->
# Status: QDifferenceIsomonodromy

This file documents the status of the QDifferenceIsomonodromy roadmap up until `4deea3d` (2026-12-27T22:52:40Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, the regular singular theory, is done, and every other layer is partial. On curves, Layer 1 now covers bundle gluing, Smith types, the determinant divisor and its degree, modifications and regularization along orbits (§§1.2–1.4). The elementary modifications of §1.5 have their local pieces but no assembled theorem. No declarations were found for §§5.3–5.4, the ascending filtrations of §§3.9–3.11 and §§5.7–5.9, or the rational-slope and stack parts of Layer 4.

### Named results

- **Regular singular modules are constant systems.** For `‖q‖ < 1`, constant systems with Laurent-polynomial intertwiners are [equivalent to the regular singular category](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/RegularSingular/Constant/Equivalence.html#TauCeti.ConstantDifferenceSystem.isEquivalence_toRegularSingular), and the equivalence is braided monoidal.
- **The Birkhoff–Guenther normal form.** For integral slopes, a unique unitriangular gauge takes a block upper triangular system to a unique normal form ([`meromorphicGerms.existsUnique_birkhoffGuenther`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/BirkhoffGuenther.html#TauCeti.meromorphicGerms.existsUnique_birkhoffGuenther)).
- **Stokes classes detect analytic equivalence.** Integral-slope systems with the same graded model have equal q-Stokes classes exactly when a holomorphic unitriangular gauge on `ℂˣ` relates them ([`stokesClass_eq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/Torsor.html#TauCeti.stokesClass_eq_iff)).
- **Connection matrices detect rational gauge equivalence.** Two systems regular singular at `0` and `∞` have the same Birkhoff connection matrix exactly when a rational horizontal gauge relates them ([`BirkhoffEndpointData.connectionMatrix_eq_iff_exists_gauge`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/ConnectionMatrix/Gauge.html#TauCeti.RiemannSurface.MeromorphicFunction.BirkhoffEndpointData.connectionMatrix_eq_iff_exists_gauge)).
- **Degree zero of the determinant divisor.** On a proper integral curve whose shift is defined over the base field, the determinant divisor of a rational difference connection [has relative degree zero](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/DeterminantDivisor.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.relativeDegree_determinantDivisor_connectionIso). It rests on [lattice gluing on curves](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/LocalLattice/Gluing.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.exists_forall_modelLattice_eq_of_eventually_eq_span).

### Notable definitions and infrastructure

- **The determinant divisor of a rational bundle map** has [lattice indices as its coefficients](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/LocalLattice/DeterminantDivisor.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.determinantDivisor), the sums of the local Smith exponents. It is additive under composition and direct sums, commutes with pullback, and its class depends only on the two bundles.
- **The singular support of a rational difference connection** is [where the two local lattices differ](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/SingularSupport.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.singularSupport), and it is finite on curves. Any finite set containing no complete orbit [can be regularized](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/Regularization.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.exists_regularizesOn), which is the transport along singular orbits of §1.4.
- **Modification of a rational difference connection** [transports the connection](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/Modification.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.modify) along a rational bundle isomorphism by `(σ*G)AG⁻¹`, and it [shifts the determinant divisor by a difference of translates](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/DeterminantDivisor.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.determinantDivisor_modify).

### Roadmap coverage

- **Layer 2** is done.
- **Layer 0** is partial. It lacks the `σ = id` case and the direct §0.2a comparison of Laurent q-difference modules with modified q-connections. Local-frame presentations over general rings and the singular support under `r`-shift reversal are also missing.
- **Layer 1** is partial.
  - On curves, §§1.2–1.4 are in place, apart from the dual rule for Smith types of bundles.
  - §1.5 has kernel-lift independence, the local diagonal frames at simple zeros and poles, and the elementary gauge on `ℙ¹`. It lacks the assembled statement: the zero move, the degree change, the inverses and finite compositions.
  - §1.1 lacks its tensor, dual and pullback comparisons. §1.6 has relative connections, enlargement, base change and the comparison with rational connections, but not descent. §§1.7–1.8 are not done.
- **Layer 3** is partial. It has module slopes, pure normal forms and their classification, Galois descent and integral-slope cohomology. It also has Laurent models when the orbit operator has a constant matrix. It lacks the slope filtration (§3.2), tensor and dual slope rules, cohomology and Laurent models for all pure modules, and §§3.7–3.11.
- **Layers 4–7** are partial.
  - Layer 4 has §4.1 and, for integral slopes, §§4.3–4.4.
  - Layer 5 has §5.5, the extension of maps from §5.1, and a weak annulus factorization.
  - Layer 6 has §§6.2–6.3, §6.5, the core of §6.7, and §6.4 for regular singular systems.
  - Layer 7 has §§7.1–7.2 and the forward and backward Schlesinger steps.

## The frontier

- **Elementary modifications (§1.5).** With local diagonal frames in hand, the kernel-lift modification still needs the move of the zero to `a/q`, the determinant ratio `(qz − a)/(z − a)`, the bundle degree change by one, and the inverse changes.
- **Generic-fibre comparisons (§1.1).** The generic-fibre equivalence still lacks its tensor, dual, determinant and pullback comparisons.
- **The slope filtration of modules (§3.2).** Operators factor at non-slope thresholds, but the unique filtration with pure quotients is not built. The converse "regular singular implies all slopes zero" is also missing, and §4.6 waits on both.
- **Laurent models of all pure modules (§3.6).** Every pure module still needs a basis on which the orbit operator has a constant matrix.
- **Connection data of rational modules (§5.4).** Nothing has landed. The arbitrary-slope connection-matrix test of §6.4 and the two-filtration equivalence of §5.7 both depend on it.
