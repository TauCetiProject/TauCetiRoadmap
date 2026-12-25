<!--tauceti-status:v1 {"roadmap":"QDifferenceIsomonodromy","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"σ = id; §0.2a comparison with modified q-connections; local-frame matrix presentations over general rings; singular support under r-shift reversal","state":"partial"},{"id":"Layer 1","remaining":"§1.1 comparisons, lattice gluing, lattice side of §1.4, elementary modifications (§1.5), descent (§1.6), decorated groupoids (§1.7), §1.8","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"module slope filtration (§3.2), tensor/dual slope rules, rational-slope cohomology, Laurent model isomorphism (§3.6), §§3.7–3.8","state":"partial"},{"id":"Layer 4","remaining":"representability (§4.2), realizing every Stokes class (§4.5), rational slopes (§4.6), quotient stack (§4.7)","state":"partial"},{"id":"Layer 5","remaining":"Laurent models for mixed modules (§5.1), full meromorphic Birkhoff factorization (§5.2), §§5.3–5.4 and 5.6","state":"partial"},{"id":"Layer 6","remaining":"transport via §5.4 (§6.1), connection-matrix test (§6.4), uniform pole bounds (§6.6) feeding §6.7","state":"partial"},{"id":"Layer 7","remaining":"iterates on finite time ranges and path independence (§7.3), q-Schlesinger equations (§7.4), §7.5","state":"partial"}],"readme_sha":"53e352d0aa4958e08094370b63a3e069bd645d64936e098cbcd4af64cc8ef907","roadmap":"QDifferenceIsomonodromy","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: QDifferenceIsomonodromy

This file documents the status of the QDifferenceIsomonodromy roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2, the regular singular theory, is done. The integral-slope analytic classification of Layer 4 reaches the Stokes class and its gap filtration, but not every class is yet realized. Every other layer is partial. The global reconstruction (§§5.3–5.4) and the rational-slope and stack parts of Layers 3 and 4 have not started.

### Named results

- **Regular singular modules are constant systems.** For `‖q‖ < 1`, constant systems with Laurent-polynomial intertwiners are [equivalent to the regular singular category](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/RegularSingular/Constant/Equivalence.html#TauCeti.ConstantDifferenceSystem.isEquivalence_toRegularSingular), and the equivalence is [braided monoidal](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/RegularSingular/Constant/Monoidal.html#TauCeti.ConstantDifferenceSystem.instBraidedComplexFullSubcategoryFrobeniusModuleCatSubtypeGermNhdsWithinOfNatComplSetSingletonMemSubringMeromorphicGermsToRingHomToRingEquivCoeMonoidHomUnitsAlgEquivRescaleIsRegularSingularToRegularSingular).
- **The Birkhoff–Guenther normal form.** For integral slopes, a block upper triangular system has a unique unitriangular gauge to a unique normal form ([`meromorphicGerms.existsUnique_birkhoffGuenther`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/BirkhoffGuenther.html#TauCeti.meromorphicGerms.existsUnique_birkhoffGuenther)).
- **Stokes classes detect analytic equivalence.** Two integral-slope systems with the same graded model have equal q-Stokes classes exactly when a holomorphic block unitriangular gauge on `ℂˣ` relates them ([`stokesClass_eq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/Torsor.html#TauCeti.stokesClass_eq_iff)).
- **The Birkhoff connection matrix.** A rational system that is regular singular at `0` and `∞` has the matrix `P = E_{C∞}⁻¹ M E_{C₀}` on `ℂˣ/q^ℤ` ([`BirkhoffEndpointData.connectionMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/ConnectionMatrix.html#TauCeti.RiemannSurface.MeromorphicFunction.BirkhoffEndpointData.connectionMatrix)).
- **The determinant divisor has degree zero.** For a rational difference matrix in arbitrary local frames, the divisor of summed Smith exponents [has degree zero](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Divisor/LocalFrames.html#AlgEquiv.degree_detDivisor_gaugeLocalFrames_ofRational). A change of frames [moves it by a difference of translates](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Divisor/LocalFrames.html#AlgEquiv.detDivisor_gaugeLocalFrames), which is the §1.4 formula.

### Notable definitions and infrastructure

- **The gap filtration of the Stokes sheaf** is [central](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/GapFiltration.html#TauCeti.StokesSection.commutator_top_gapSubgroup_le). Its successive quotients are [sheaves of horizontal Hom blocks](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/GapFiltration.html#TauCeti.isGroupExtension_stokesFiltrationIncl_stokesFiltrationToGap).
- **`Ext¹` as difference cohomology** ([`FrobeniusModuleCat.extOneAddEquivDualTensor`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/SkewLaurent/Ext/Basic.html#TauCeti.FrobeniusModuleCat.extOneAddEquivDualTensor)) identifies extensions with cocycles.
- **Analytic and formal horizontal maps agree for pure normal forms.** Laurent expansion is a [bijection on horizontal matrices](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/PureNormalForm/Horizontal.html#TauCeti.meromorphicGerms.bijOn_horizontal_pureNormalForm) between any two rational-slope normal forms. This is the normal-form case of §3.2's full faithfulness.

### Roadmap coverage

- **Layer 2** is done. The last item of §2.5 is in the index: when both spectra lie in the fundamental annulus `‖q‖ < |a| ≤ 1`, every horizontal germ matrix [comes from a unique constant matrix](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/ConstantSystem.html#TauCeti.meromorphicGerms.horizontal_iff_existsUnique_constantMatrix).
- **Layer 0** is partial. It has the equivalence with `ℤ`-equivariant modules, [restricted to finite projectives](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/SkewLaurent/FiniteProjective.html#TauCeti.FrobeniusModuleCat.equivariantFiniteProjectiveEquivalence), and the skew Laurent and scalar-extension comparisons. Still missing:
  - the `σ = id` case;
  - the §0.2a comparison with modified q-connections;
  - matrix presentations in local frames over general rings;
  - transport of the singular support under `r`-shift reversal.
- **Layer 1** is partial. It has the generic-fibre equivalence, lattice criteria, Smith types with their direct sum, dual and tensor rules, the determinant divisor, the determinant part of §1.4 with orbit invariance, relative connections and `Q_mer`. Still missing:
  - the §1.1 comparisons and lattice gluing;
  - the lattice side of §1.4;
  - §1.5 elementary modifications;
  - descent (§1.6), decorated groupoids (§1.7) and §1.8.
- **Layer 3** is partial. It has module slopes, operator factorization, pure normal forms with their Hom, dual and tensor rules, Galois descent and integral-slope cohomology. For §3.6, the [comparison from the orbit-finite submodule](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/LaurentModel.html#TauCeti.meromorphicGerms.laurentModelComparison) is defined. Still missing: the module slope filtration (§3.2), tensor and dual slope rules, rational-slope cohomology, the rest of §3.6, and §§3.7–3.8.
- **Layers 4–7** are partial.
  - Layer 4 has §4.1, and §§4.3–4.4 for integral slopes. It lacks representability (§4.2) and realization of every class (§4.5), and §§4.6–4.7 are untouched.
  - Layer 5 has §5.5, the extension of maps from §5.1 and a weak annulus factorization. Sections 5.3–5.4 and 5.6 are untouched.
  - Layer 6 has §6.5, the §6.2 criterion, the §6.3 framing results and the core of §6.7. It lacks §§6.1, 6.4 and 6.6.
  - Layer 7 has §§7.1–7.2 and the single Schlesinger step. Sections 7.3–7.5 remain.

## The frontier

- **Laurent models of pure modules (§3.6).** The orbit-finite submodule, its functor and the comparison map exist. It remains to prove that the comparison is an isomorphism for pure modules, with its tensor, dual and descent comparisons.
- **The slope filtration of modules (§3.2).** Operator-level threshold factorization and splitting exist. They still have to become the unique filtration with pure quotients, and rational slopes in §§3.5 and 4.6 wait on it.
- **Realizing Stokes classes (§4.5).** What remains is the `H¹` computation of the gap blocks and the successive lifting of torsors. That needs the elliptic-bundle cohomology of §3.7.
- **Commuting Schlesinger transformations (§7.3).** Iterates on finite time ranges and path independence remain.
- **Testing gauge equivalence by connection matrices (§6.4).** In the regular singular case, the converse from `P′ = P` to a rational gauge is open.
