<!--tauceti-status:v1 {"roadmap":"QDifferenceIsomonodromy","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"σ = id; §0.2a comparison with modified q-connections; local-frame matrix presentations over general rings; singular support under r-shift reversal","state":"partial"},{"id":"Layer 1","remaining":"§1.1 comparisons, lattice gluing, lattice side of §1.4, elementary modifications (§1.5), descent (§1.6), decorated groupoids (§1.7), relative §1.8","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"slope filtration (§3.2), tensor/dual slope rules, cohomology and Laurent models for all pure modules (§§3.5–3.6), §§3.7–3.8","state":"partial"},{"id":"Layer 4","remaining":"representability (§4.2), realizing every Stokes class (§4.5), rational slopes (§4.6), quotient stack (§4.7)","state":"partial"},{"id":"Layer 5","remaining":"Laurent models for mixed modules (§5.1), full meromorphic Birkhoff factorization (§5.2), §§5.3–5.4 and 5.6","state":"partial"},{"id":"Layer 6","remaining":"transport via §5.4 (§6.1), connection-matrix test (§6.4), uniform pole bounds (§6.6) feeding §6.7","state":"partial"},{"id":"Layer 7","remaining":"iterates on finite time ranges and path independence (§7.3), q-Schlesinger equations (§7.4), §7.5","state":"partial"}],"readme_sha":"53e352d0aa4958e08094370b63a3e069bd645d64936e098cbcd4af64cc8ef907","roadmap":"QDifferenceIsomonodromy","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: QDifferenceIsomonodromy

This file documents the status of the QDifferenceIsomonodromy roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, the regular singular theory, is done. The integral-slope analytic classification of Layer 4 reaches the Stokes class and its gap filtration, but not every class has been realized yet. Laurent models (§3.6) and rational-slope cohomology (§3.5) now work for normal forms but not yet for all pure modules. Every other layer is partial. The global reconstruction (§§5.3–5.4) and the rational-slope and stack parts of Layer 4 have not started.

### Named results

- **Regular singular modules are constant systems.** For `‖q‖ < 1`, constant systems with Laurent-polynomial intertwiners are [equivalent to the regular singular category](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/RegularSingular/Constant/Equivalence.html#TauCeti.ConstantDifferenceSystem.isEquivalence_toRegularSingular), and the equivalence is braided monoidal.
- **The Birkhoff–Guenther normal form.** For integral slopes, a block upper triangular system has a unique unitriangular gauge to a unique normal form ([`meromorphicGerms.existsUnique_birkhoffGuenther`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/BirkhoffGuenther.html#TauCeti.meromorphicGerms.existsUnique_birkhoffGuenther)).
- **Stokes classes detect analytic equivalence.** Integral-slope systems with the same graded model have equal q-Stokes classes exactly when a holomorphic unitriangular gauge on `ℂˣ` relates them ([`stokesClass_eq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/Torsor.html#TauCeti.stokesClass_eq_iff)).
- **The determinant divisor has degree zero.** For a rational difference matrix in arbitrary local frames, the divisor of summed Smith exponents [has degree zero](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Divisor/LocalFrames.html#AlgEquiv.degree_detDivisor_gaugeLocalFrames_ofRational). A change of frames moves it by a difference of translates, as in §1.4.
- **Laurent models recover the module.** If `q^r` has infinite order and the orbit operator `z^(−a)Φ^r` has a constant matrix in some basis, Jordan blocks allowed, then scalar extension of the Laurent model [is an isomorphism onto the module](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/LaurentModel.html#TauCeti.meromorphicGerms.isIso_laurentModelComparison_of_orbitOp_matrix).

### Notable definitions and infrastructure

- **The gap filtration of the Stokes sheaf** is [central](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/GapFiltration.html#TauCeti.StokesSection.commutator_top_gapSubgroup_le), and its successive quotients are sheaves of horizontal Hom blocks.
- **Difference cohomology with its connecting map.** `Ext¹` is [identified with cocycles](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/SkewLaurent/Ext/Basic.html#TauCeti.FrobeniusModuleCat.extOneAddEquivDualTensor), and short exact sequences have an exact [connecting map](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Cohomology/Exact.html#CategoryTheory.ShortComplex.ShortExact.frobeniusConnecting) from fixed vectors to coinvariants.
- **The Birkhoff connection matrix** of a system regular singular at `0` and `∞` ([`BirkhoffEndpointData.connectionMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/ConnectionMatrix.html#TauCeti.RiemannSurface.MeromorphicFunction.BirkhoffEndpointData.connectionMatrix)) is the global invariant for Layers 5 and 6.

### Roadmap coverage

- **Layer 2** is done.
- **Layer 0** is partial. It lacks the `σ = id` case, the §0.2a comparison with modified q-connections, local-frame presentations over general rings, and the singular support under `r`-shift reversal.
- **Layer 1** is partial. It has the generic-fibre equivalence, Smith types, the determinant divisor, relative connections, and local lattices standard in a rational basis away from finitely many codimension-one points. It lacks the §1.1 comparisons, lattice gluing, the lattice side of §1.4, §§1.5–1.7, and relative §1.8; only the complex-point comparison of completed jets with formal Laurent series is there.
- **Layer 3** is partial. It has module slopes, pure normal forms with their classification, Galois descent, integral-slope cohomology, and for `E(r,a,c)` rational-slope cohomology, with [cokernel of dimension `d` at slope `−d/r`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/PureNormalForm/Cohomology.html#TauCeti.meromorphicGerms.finrank_quotient_range_rescaleFrobeniusSubOne_pureNormalForm_neg). It has §3.6 in the constant-orbit-matrix case. Still missing: the slope filtration of §3.2, tensor and dual slope rules, cohomology and Laurent models for all pure modules, and §§3.7–3.8.
- **Layers 4–7** are partial.
  - Layer 4 has §4.1, and §§4.3–4.4 for integral slopes. It lacks representability (§4.2) and realization of every class (§4.5), and §§4.6–4.7 are untouched.
  - Layer 5 has §5.5, the extension of maps from §5.1 and a weak annulus factorization. Sections 5.3–5.4 and 5.6 are untouched.
  - Layer 6 has §6.5, the §6.2 criterion, the §6.3 framing results and the core of §6.7. It lacks §§6.1, 6.4 and 6.6.
  - Layer 7 has §§7.1–7.2 and the forward and backward Schlesinger steps with their uniqueness. Sections 7.3–7.5 remain.

## The frontier

- **Laurent models of all pure modules (§3.6).** The isomorphism holds whenever the orbit operator has a constant matrix in some basis. What remains is to produce such a basis for every pure module, and to add the tensor, dual and direct-sum comparisons.
- **The slope filtration of modules (§3.2).** Operator-level factorization and splitting exist, but must still become the unique filtration with pure quotients, and rational slopes in §4.6 wait on it.
- **Rational-slope cohomology beyond normal forms (§3.5).** The dimensions are known for `E(r,a,c)`. They still have to reach the indecomposables `E(r,a,c) ⊗ Uₘ` and the formal side, giving the `Ext¹` formula between pure modules.
- **Realizing Stokes classes (§4.5).** The `H¹` of the gap blocks and the successive lifting of torsors remain, needing the elliptic-bundle cohomology of §3.7.
- **Testing gauge equivalence by connection matrices (§6.4).** Equal connection matrices alone do not suffice: [constant systems `1` and `3` at `q = 1/2`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/ConnectionMatrix.html#TauCeti.RiemannSurface.MeromorphicFunction.connectionMatrix_ofConstant_one_eq_three_and_not_exists_gauge_half) are a counterexample. The converse that uses the endpoint extension hypotheses is still open.
