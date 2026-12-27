<!--tauceti-status:v1 {"roadmap":"QDifferenceIsomonodromy","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"σ = id; §0.2a comparison with modified q-connections; local-frame matrix presentations over general rings; singular support under r-shift reversal","state":"partial"},{"id":"Layer 1","remaining":"§1.1 tensor/dual/pullback comparisons; assembled §1.5 (diagonal frame, zero move, degree, inverses); §1.6 descent; §§1.7–1.8","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"slope filtration (§3.2) and its regular-singular converse, tensor/dual slope rules, cohomology and Laurent models for all pure modules, §§3.7–3.8","state":"partial"},{"id":"Layer 4","remaining":"representability (§4.2), realizing every Stokes class (§4.5), rational slopes (§4.6), quotient stack (§4.7)","state":"partial"},{"id":"Layer 5","remaining":"Laurent models for mixed modules (§5.1), full meromorphic Birkhoff factorization (§5.2), §§5.3–5.4 and 5.6","state":"partial"},{"id":"Layer 6","remaining":"transport via §5.4 (§6.1), arbitrary-slope connection-matrix test (§6.4), uniform pole bounds (§6.6) feeding §6.7","state":"partial"},{"id":"Layer 7","remaining":"iterates on finite time ranges and path independence (§7.3), q-Schlesinger equations (§7.4), §7.5","state":"partial"}],"readme_sha":"53e352d0aa4958e08094370b63a3e069bd645d64936e098cbcd4af64cc8ef907","roadmap":"QDifferenceIsomonodromy","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: QDifferenceIsomonodromy

This file documents the status of the QDifferenceIsomonodromy roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, the regular singular theory, is done, and every other layer is partial. Layer 1 now has lattice gluing on curves and the Smith type and determinant divisor of §1.3 for bundles. The elementary modifications of §1.5 have all their pieces but no assembled theorem. Nothing for §§5.3–5.4, nor for the rational-slope and stack parts of Layer 4, has landed.

### Named results

- **Regular singular modules are constant systems.** For `‖q‖ < 1`, constant systems with Laurent-polynomial intertwiners are [equivalent to the regular singular category](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/RegularSingular/Constant/Equivalence.html#TauCeti.ConstantDifferenceSystem.isEquivalence_toRegularSingular), and the equivalence is braided monoidal.
- **The Birkhoff–Guenther normal form.** For integral slopes, a unique unitriangular gauge takes a block upper triangular system to a unique normal form ([`meromorphicGerms.existsUnique_birkhoffGuenther`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/BirkhoffGuenther.html#TauCeti.meromorphicGerms.existsUnique_birkhoffGuenther)).
- **Stokes classes detect analytic equivalence.** Integral-slope systems with the same graded model have equal q-Stokes classes exactly when a holomorphic unitriangular gauge on `ℂˣ` relates them ([`stokesClass_eq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/Torsor.html#TauCeti.stokesClass_eq_iff)).
- **Connection matrices detect rational gauge equivalence.** Two systems regular singular at `0` and `∞` have the same Birkhoff connection matrix exactly when a rational horizontal gauge relates them ([`BirkhoffEndpointData.connectionMatrix_eq_iff_exists_gauge`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/ConnectionMatrix/Gauge.html#TauCeti.RiemannSurface.MeromorphicFunction.BirkhoffEndpointData.connectionMatrix_eq_iff_exists_gauge)).
- **Bundles from lattices on curves.** On an integral scheme with Noetherian underlying space of dimension at most one, take free full lattices spanned by one finite set away from finitely many points. They [come from a bundle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/LocalLattice/Gluing.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.exists_forall_modelLattice_eq_of_eventually_eq_span), and every bundle is [recovered from its lattices](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/LocalLattice/Gluing.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.modelIso).

### Notable definitions and infrastructure

- **The determinant divisor of a rational bundle map** has [lattice indices as its coefficients](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/LocalLattice/DeterminantDivisor.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.determinantDivisor). It is additive under composition, and its class depends only on the two bundles. A lattice-preserving rational isomorphism extends to an isomorphism [exactly when the divisor has weighted degree zero](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/LocalLattice/DeterminantDivisor.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.existsUnique_genericFiber_mapIso_eq_iff_weightedDegree_eq_zero).
- **Modification of a rational difference connection** [transports the connection](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/Modification.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.modify) along a rational bundle isomorphism. On `ℙ¹` it acts on the [system matrix](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/ProjectiveLine/Matrix.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.qSystemMatrix) by `G(qz)A(z)G(z)⁻¹`. On a curve, two modifications are [uniquely isomorphic exactly when their lattices agree](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/Modification.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.existsUnique_toWithRationalHom_mapIso_eq_iff_forall_codimensionOnePoint_modifiedLattice_eq).
- **The Birkhoff connection matrix** of a system regular singular at `0` and `∞` ([`BirkhoffEndpointData.connectionMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/ConnectionMatrix.html#TauCeti.RiemannSurface.MeromorphicFunction.BirkhoffEndpointData.connectionMatrix)) is the global invariant for Layers 5 and 6.

### Roadmap coverage

- **Layer 2** is done.
- **Layer 0** is partial. It lacks:
  - the `σ = id` case;
  - the §0.2a comparison with modified q-connections;
  - local-frame presentations over general rings;
  - the singular support under `r`-shift reversal.
- **Layer 1** is partial.
  - §1.2 is in place on curves: gluing, the extension criteria, and the tensor, dual and determinant lattice rules. §1.3 and §1.4 are in place too.
  - Of §1.5, it has:
    - [kernel-lift independence](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/LocalLattice/ElementaryModification.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.modifiedLattice_eq_sup_span_of_covBy);
    - the simple-pole principal part;
    - the matrix of a modification in a diagonal frame.
  - It lacks the §1.1 tensor, dual and pullback comparisons and the assembled §1.5. In §1.6, relative connections, enlargement and base change exist, but descent does not. §§1.7–1.8 are not done.
- **Layer 3** is partial. It has module slopes, pure normal forms and their classification, Galois descent, and integral-slope cohomology. It also has Laurent models when the orbit operator has a constant matrix. It lacks the slope filtration (§3.2), tensor and dual slope rules, cohomology and Laurent models for all pure modules, and §§3.7–3.8.
- **Layers 4–7** are partial.
  - Layer 4 has §4.1 and, for integral slopes, §§4.3–4.4.
  - Layer 5 has §5.5, the extension of maps from §5.1, and a weak annulus factorization.
  - Layer 6 has §§6.2–6.3, §6.5, the core of §6.7, and §6.4 for regular singular systems.
  - Layer 7 has §§7.1–7.2 and the forward and backward Schlesinger steps.

## The frontier

- **Elementary modifications (§1.5).** The kernel-lift modification still needs a frame in which its generic map is `diag(z − a, 1, …, 1)`. The zero move to `a/q`, the degree change and the inverse changes then have to be stated for it. A [basis of the lower modification](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Basis/Modification.html#Module.Basis.lowerModification) now exists as the input.
- **Generic-fibre comparisons (§1.1).** Comparisons of the generic-fibre equivalence with tensor, dual, determinant and pullback of connections are still missing.
- **The slope filtration of modules (§3.2).** Operator-level factorization exists, but not the unique filtration with pure quotients. The converse "regular singular implies all slopes zero" is also missing, and §4.6 waits on this.
- **Laurent models of all pure modules (§3.6).** Every pure module still needs a basis on which the orbit operator has a constant matrix.
- **The connection-matrix test beyond regular singular systems (§6.4).** This needs the connection triples of §5.4, and nothing for §5.4 has landed.
