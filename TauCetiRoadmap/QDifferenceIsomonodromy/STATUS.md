<!--tauceti-status:v1 {"roadmap":"QDifferenceIsomonodromy","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"σ = id; §0.2a comparison with modified q-connections; local-frame matrix presentations over general rings; singular support under r-shift reversal","state":"partial"},{"id":"Layer 1","remaining":"§1.1 comparisons, lattice gluing beyond affine Dedekind bases, kernel-lift form of §1.5, descent (§1.6), decorated groupoids (§1.7), relative §1.8","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"slope filtration (§3.2) and its regular-singular converse, tensor/dual slope rules, cohomology and Laurent models for all pure modules, §§3.7–3.8","state":"partial"},{"id":"Layer 4","remaining":"representability (§4.2), realizing every Stokes class (§4.5), rational slopes (§4.6), quotient stack (§4.7)","state":"partial"},{"id":"Layer 5","remaining":"Laurent models for mixed modules (§5.1), full meromorphic Birkhoff factorization (§5.2), §§5.3–5.4 and 5.6","state":"partial"},{"id":"Layer 6","remaining":"transport via §5.4 (§6.1), arbitrary-slope connection-matrix test (§6.4), uniform pole bounds (§6.6) feeding §6.7","state":"partial"},{"id":"Layer 7","remaining":"iterates on finite time ranges and path independence (§7.3), q-Schlesinger equations (§7.4), §7.5","state":"partial"}],"readme_sha":"53e352d0aa4958e08094370b63a3e069bd645d64936e098cbcd4af64cc8ef907","roadmap":"QDifferenceIsomonodromy","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: QDifferenceIsomonodromy

This file documents the status of the QDifferenceIsomonodromy roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, the regular singular theory, is done. Every other layer is partial. Layer 6 now has the connection-matrix test of §6.4 in the regular singular case. In Layer 1, both halves of the elementary modifications of §1.5 exist but are not yet joined. Nothing for §§5.3–5.4, nor for the rational-slope and stack parts of Layer 4, has landed.

### Named results

- **Regular singular modules are constant systems.** For `‖q‖ < 1`, constant systems with Laurent-polynomial intertwiners are [equivalent to the regular singular category](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/RegularSingular/Constant/Equivalence.html#TauCeti.ConstantDifferenceSystem.isEquivalence_toRegularSingular), and the equivalence is braided monoidal.
- **The Birkhoff–Guenther normal form.** For integral slopes, a unique unitriangular gauge takes a block upper triangular system to a unique normal form ([`meromorphicGerms.existsUnique_birkhoffGuenther`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/BirkhoffGuenther.html#TauCeti.meromorphicGerms.existsUnique_birkhoffGuenther)).
- **Stokes classes detect analytic equivalence.** Integral-slope systems with the same graded model have equal q-Stokes classes exactly when a holomorphic unitriangular gauge on `ℂˣ` relates them ([`stokesClass_eq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/Torsor.html#TauCeti.stokesClass_eq_iff)).
- **Connection matrices detect rational gauge equivalence.** Take two systems regular singular at `0` and `∞`, with endpoint solutions related by meromorphic gauges at each end. They have the same Birkhoff connection matrix exactly when a rational horizontal gauge relates them ([`BirkhoffEndpointData.connectionMatrix_eq_iff_exists_gauge`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/ConnectionMatrix/Gauge.html#TauCeti.RiemannSurface.MeromorphicFunction.BirkhoffEndpointData.connectionMatrix_eq_iff_exists_gauge)).
- **Modifications are determined by their lattices.** On a curve, two modifications of a rational difference connection are related by a unique regular horizontal isomorphism exactly when they prescribe the same lattices at every codimension-one point ([`existsUnique_toWithRationalHom_mapIso_eq_iff_forall_codimensionOnePoint_modifiedLattice_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/Modification.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.existsUnique_toWithRationalHom_mapIso_eq_iff_forall_codimensionOnePoint_modifiedLattice_eq)).

### Notable definitions and infrastructure

- **Modification of a rational difference connection** [transports the connection](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/Modification.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.modify) along a rational bundle isomorphism by `(σ*g)Ag⁻¹`, compatibly with composites and inverses.
- **The gap filtration of the Stokes sheaf** is [central](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/GapFiltration.html#TauCeti.StokesSection.commutator_top_gapSubgroup_le). Its successive quotients are sheaves of horizontal Hom blocks.
- **The Birkhoff connection matrix** of a system regular singular at `0` and `∞` ([`BirkhoffEndpointData.connectionMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/ConnectionMatrix.html#TauCeti.RiemannSurface.MeromorphicFunction.BirkhoffEndpointData.connectionMatrix)) is the global invariant for Layers 5 and 6.

### Roadmap coverage

- **Layer 2** is done.
- **Layer 0** is partial. It lacks the `σ = id` case, the §0.2a comparison with modified q-connections, local-frame presentations over general rings, and the singular support under `r`-shift reversal.
- **Layer 1** is partial. It has:
  - the generic-fibre equivalence, Smith types and the [degree-zero determinant divisor](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Divisor/LocalFrames.html#AlgEquiv.degree_detDivisor_gaugeLocalFrames_ofRational);
  - §1.4, and the §1.2 extension criteria and tensor, dual and determinant lattice rules;
  - the matrix and lattice halves of §1.5, with composites and the degree change.

  It lacks the §1.1 tensor, dual, determinant and pullback comparisons, lattice gluing beyond affine Dedekind bases, the kernel-lift form of §1.5, and §§1.6–1.8.
- **Layer 3** is partial. It has module slopes, pure normal forms with their classification, Galois descent, integral-slope cohomology, rational-slope cohomology for `E(r,a,c)`, and Laurent models when the orbit operator has a constant matrix. Cyclic modules with all slopes zero are regular singular. It lacks the slope filtration (§3.2) and the converse of that criterion, tensor and dual slope rules, cohomology and Laurent models for all pure modules, and §§3.7–3.8.
- **Layers 4–7** are partial.
  - Layer 4 has §4.1 and, for integral slopes, §§4.3–4.4. It lacks §4.2, §4.5, §4.6 and §4.7.
  - Layer 5 has §5.5, the extension of maps from §5.1, and a weak annulus factorization. Nothing for §§5.3–5.4 or 5.6 has landed.
  - Layer 6 has §6.5, the §6.2 criterion, the §6.3 framing results, the core of §6.7, and §6.4 for regular singular systems. It lacks §6.1, the arbitrary-slope §6.4, and §6.6.
  - Layer 7 has §§7.1–7.2 and the forward and backward Schlesinger steps. Sections 7.3–7.5 remain.

## The frontier

- **Elementary modifications (§1.5).** What remains:
  - showing that enlarging `Λ_a` by `t⁻¹` times a kernel lift is independent of the lift and realizes `diag(z − a, 1, …, 1)`;
  - the pole case.
- **Gluing lattices into bundles (§1.2).** Gluing has been done [over the spectrum of a Dedekind domain](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/Affine/Lattice.html#TauCeti.AlgebraicGeometry.exists_isFullLattice_saturation_primeCompl_eq_and_isFiniteLocallyFree_tilde), but not yet on projective curves such as `ℙ¹`.
- **The slope filtration of modules (§3.2).** Operator-level factorization exists, but it is not yet the unique filtration with pure quotients. The converse "regular singular implies all slopes zero" is also missing. §4.6 waits on this.
- **Laurent models of all pure modules (§3.6).** Every pure module still needs a basis on which the orbit operator has a constant matrix.
- **The connection-matrix test beyond regular singular systems (§6.4).** This needs the connection triples of §5.4, and nothing for §5.4 has landed.
