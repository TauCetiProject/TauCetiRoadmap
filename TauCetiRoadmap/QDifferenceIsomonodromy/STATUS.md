<!--tauceti-status:v1 {"roadmap":"QDifferenceIsomonodromy","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f","ts":"2026-12-21T12:28:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"σ = id; EquivariantModuleCat and §0.2a Laurent comparisons; tensor/dual/determinant model comparisons; local frames and r-shift reversal","state":"partial"},{"id":"Layer 1","remaining":"§1.1 tensor/dual/det/pullback comparisons, lattice gluing, determinant divisor, modifications (§§1.4–1.5), descent in §1.6, §§1.7–1.8","state":"partial"},{"id":"Layer 2","remaining":"tensor (monoidal) comparison for the §2.5 equivalence of constant and regular singular systems","state":"partial"},{"id":"Layer 3","remaining":"slope filtration (§3.2), tensor/dual slope rules, rational-slope cohomology, Laurent-model isomorphism (§3.6), §§3.7–3.8","state":"partial"},{"id":"Layer 4","remaining":"representability (§4.2), realization of Stokes classes (§4.5), rational slopes (§4.6), quotient stack (§4.7)","state":"partial"},{"id":"Layer 5","remaining":"Laurent models for mixed modules (§5.1), Birkhoff factorization (§5.2), §§5.3–5.4 and 5.6","state":"partial"},{"id":"Layer 6","remaining":"transport via §5.4 (§6.1), connection-matrix test (§6.4), gluing with pole bounds and continuous time (§§6.6–6.7)","state":"partial"},{"id":"Layer 7","remaining":"reordering d factors with rationality (§7.1), commuting transformations and q-Schlesinger equations (§§7.3–7.5)","state":"partial"}],"readme_sha":"53e352d0aa4958e08094370b63a3e069bd645d64936e098cbcd4af64cc8ef907","roadmap":"QDifferenceIsomonodromy","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f"}-->
# Status: QDifferenceIsomonodromy

This file documents the status of the QDifferenceIsomonodromy roadmap up until `59c6e45` (2026-12-21T12:28:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, the regular singular theory, is complete apart from a tensor comparison for its main equivalence. Layer 4 has the full integral-slope analytic machinery up to the Stokes class, but it does not yet realize every class. Every other layer, Layer 5 included, has begun but is partial. The global reconstruction (§§5.2–5.4) and the rational-slope and stack parts of Layers 3 and 4 have not started.

### Named results

- **Regular singular modules are constant systems.** For `‖q‖ < 1`, constant systems with Laurent-polynomial intertwiners are [equivalent to the regular singular category](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/RegularSingular/Constant/Equivalence.html#TauCeti.ConstantDifferenceSystem.isEquivalence_toRegularSingular). The reduction covers resonance and Jordan blocks ([`FrobeniusModuleCat.isRegularSingular_iff_exists_iso_ofConstant`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/RegularSingular/Constant/Reduction.html#TauCeti.FrobeniusModuleCat.isRegularSingular_iff_exists_iso_ofConstant)).
- **The Birkhoff–Guenther normal form.** For integral slopes, a block upper triangular system has a unique unitriangular gauge to a unique normal form ([`meromorphicGerms.existsUnique_birkhoffGuenther`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/BirkhoffGuenther.html#TauCeti.meromorphicGerms.existsUnique_birkhoffGuenther)).
- **Stokes classes detect analytic equivalence.** Two integral-slope systems with the same graded model have equal q-Stokes classes exactly when a holomorphic block unitriangular gauge on `ℂˣ` relates them ([`stokesClass_eq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/Torsor.html#TauCeti.stokesClass_eq_iff)). Birkhoff–Guenther coordinates [inject into the classes](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/Torsor.html#TauCeti.birkhoffGuentherStokesClass_injective).
- **The Birkhoff connection matrix.** A rational system that is regular singular at `0` and `∞` [admits endpoint data](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/ConnectionMatrix.html#TauCeti.RiemannSurface.MeromorphicFunction.exists_birkhoffEndpointData_of_isRegularSingular). This gives the matrix `P = E_{C∞}⁻¹ M E_{C₀}` on `ℂˣ/q^ℤ` ([`BirkhoffEndpointData.connectionMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/ConnectionMatrix.html#TauCeti.RiemannSurface.MeromorphicFunction.BirkhoffEndpointData.connectionMatrix)), with tensor, dual and shearing rules.
- **Slopes of a difference module.** The multiplicities [do not depend on the cyclic presentation](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/NewtonPolygon.html#TauCeti.FrobeniusModuleCat.slopeMultiplicity_eq_of_cyclicPresentation) and [sum to the rank](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/NewtonPolygon.html#TauCeti.FrobeniusModuleCat.finsum_slopeMultiplicity_eq_finrank). The degree equals [`−v(det A)`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/NewtonPolygon.html#TauCeti.FrobeniusModuleCat.newtonDegree_eq_neg_untop₀_valuation_det_systemMatrix).

### Notable definitions and infrastructure

- **Summation gauges** ([`summationGauge`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Summation.html#TauCeti.summationGauge)) are the unique pole-bounded gauges `F_c` along each admissible direction. They depend only on `c` modulo `q^ℤ`, and their transitions give the Stokes cocycle used in §§4.4–4.5.
- **`Ext¹` as difference cohomology** ([`FrobeniusModuleCat.extOneAddEquivDualTensor`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/SkewLaurent/Ext/Basic.html#TauCeti.FrobeniusModuleCat.extOneAddEquivDualTensor)) identifies extensions with cocycles. It drives the gap computations and the [splitting in increasing slope order](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/IntegralSlopeExt.html#TauCeti.FrobeniusModuleCat.subsingleton_extOne_of_lt).
- **Relative difference connections** ([`RelativeDifferenceConnection`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/Relative.html#TauCeti.AlgebraicGeometry.RelativeDifferenceConnection)) carry poles along an ideal sheaf. Enlargement, pullback, composition and reversal are in place, together with an [affine equivalence](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/Affine.html#TauCeti.AlgebraicGeometry.RelativeDifferenceConnection.affineEquivalence) with finite projective difference modules in the pole-free case.

### Roadmap coverage

- **Layer 2** has §§2.2–2.4 done. Section 2.3 includes the tensor and dual comparisons for `E_C`, and §2.1 includes the bundles `V_B` with gauge, tensor, dual and determinant comparisons. Section 2.5 has the equivalence and exactness, but no tensor comparison appears in the index.
- **Layer 0** is partial. What remains:
  - the `σ = id` case;
  - the comparisons with `EquivariantModuleCat` and with Laurent q-difference modules (§0.2a);
  - the tensor, dual and determinant comparisons for models;
  - local frames and the `r`-shift reversal formula.

- **Layer 1** is partial. It has the generic-fibre equivalence, lattice criteria for extending maps, Cartan exponents and relative connections. What remains:
  - the §1.1 comparisons;
  - lattice gluing;
  - the determinant divisor;
  - modifications (§§1.4–1.5);
  - descent and the analytic side of §1.6;
  - §§1.7–1.8.
- **Layer 3** is partial. It has module slopes, pure normal forms with Hom and dual, Galois descent, integral-slope cohomology and the Laurent-model submodule. What remains:
  - the slope filtration (§3.2);
  - tensor and dual rules for slopes;
  - rational-slope cohomology;
  - the model isomorphism (§3.6);
  - §§3.7–3.8.
- **Layer 4** has §§4.1, 4.3 and 4.4 essentially done for integral slopes, with §4.1 in filtered-module form. Section 4.2 lacks representability, §4.5 lacks surjectivity, and §§4.6–4.7 are untouched.
- **Layer 5** has §5.5 and the extension of maps in §5.1. Sections 5.2–5.4 and 5.6 are untouched.
- **Layer 6** has §6.5 done, along with the commuting-direction criterion of §6.2 and the framing uniqueness and bitorsor of §6.3. Sections 6.1, 6.4 and 6.6–6.7 are untouched.
- **Layer 7** has two-factor reordering, the right factor and the §7.2 [gauge shift](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Matrix/GaugeShift.html#TauCeti.MatrixDifferenceSystem.gauge_rightFactorGaugeGL_matrix_val) with its [Smith types](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Place/RatFunc/GaugeShift.html#Matrix.cartanExponents_rightFactorGaugeGL_of_charpoly_eq_prod). Reordering `d` factors and §§7.3–7.5 remain.

## The frontier

- **Realizing Stokes classes (§4.5).** Injectivity is proved. What remains is to lift torsors through the gap filtration so that every class comes from a Birkhoff–Guenther form. It needs the `H¹` comparison of §3.7.
- **The slope filtration (§3.2).** With slopes now invariant, build the unique filtration with pure quotients from right factors at the greatest slope. Rational slopes in §§3.5 and 4.1–4.2 wait on it.
- **Testing gauge equivalence by connection matrices (§6.4), regular singular case.** The connection matrix, endpoint gluing and framing uniqueness are present, so the converse from `P′ = P` to a rational gauge looks within reach.
- **Birkhoff factorization (§5.2).** It needs projective GAGA from supplier roadmaps, and it blocks §5.4 and hence §6.1.
- **Reordering `d` factors (§7.1).** Extend the two-factor swap to all permutations, rational on a Zariski-open set; this opens §7.3.
