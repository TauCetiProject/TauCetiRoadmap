<!--tauceti-status:v1 {"roadmap":"QDifferenceIsomonodromy","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"σ = id; EquivariantModuleCat and §0.2a Laurent comparisons; local frames; singular-support transport under r-shift reversal","state":"partial"},{"id":"Layer 1","remaining":"§1.1 comparisons, lattice gluing, determinant divisor, modifications (§§1.4–1.5), descent (§1.6), decorated groupoids (§1.7), §1.8","state":"partial"},{"id":"Layer 2","remaining":"constancy of maps between constant systems normalized to |q| \u003c |c| ≤ 1 (§2.5)","state":"partial"},{"id":"Layer 3","remaining":"module slope filtration (§3.2), tensor/dual slope rules, rational-slope cohomology, §§3.6–3.8","state":"partial"},{"id":"Layer 4","remaining":"representability (§4.2), realizing every Stokes class (§4.5), rational slopes (§4.6), quotient stack (§4.7)","state":"partial"},{"id":"Layer 5","remaining":"Laurent models for mixed modules (§5.1), full meromorphic Birkhoff factorization (§5.2), §§5.3–5.4 and 5.6","state":"partial"},{"id":"Layer 6","remaining":"transport via §5.4 (§6.1), connection-matrix test (§6.4), uniform pole bounds (§6.6) feeding §6.7","state":"partial"},{"id":"Layer 7","remaining":"iterates on finite time ranges and path independence (§7.3), q-Schlesinger equations (§7.4), §7.5","state":"partial"}],"readme_sha":"53e352d0aa4958e08094370b63a3e069bd645d64936e098cbcd4af64cc8ef907","roadmap":"QDifferenceIsomonodromy","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: QDifferenceIsomonodromy

This file documents the status of the QDifferenceIsomonodromy roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The regular singular theory of Layer 2 is complete except for one normalization statement, and the integral-slope analytic classification in Layer 4 reaches the Stokes class and its gap filtration, though not every class is yet realized. Reordering of matrix factors (§7.1) is done. Every layer is at least partial. The global reconstruction (§§5.3–5.4) and the rational-slope and stack parts of Layers 3 and 4 have not started.

### Named results

- **Regular singular modules are constant systems.** For `‖q‖ < 1`, constant systems with Laurent-polynomial intertwiners are [equivalent to the regular singular category](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/RegularSingular/Constant/Equivalence.html#TauCeti.ConstantDifferenceSystem.isEquivalence_toRegularSingular), and the equivalence is [braided monoidal](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/RegularSingular/Constant/Monoidal.html#TauCeti.ConstantDifferenceSystem.instBraidedComplexFullSubcategoryFrobeniusModuleCatSubtypeGermNhdsWithinOfNatComplSetSingletonMemSubringMeromorphicGermsToRingHomToRingEquivCoeMonoidHomUnitsAlgEquivRescaleIsRegularSingularToRegularSingular).
- **The Birkhoff–Guenther normal form.** For integral slopes, a block upper triangular system has a unique unitriangular gauge to a unique normal form ([`meromorphicGerms.existsUnique_birkhoffGuenther`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/BirkhoffGuenther.html#TauCeti.meromorphicGerms.existsUnique_birkhoffGuenther)).
- **Stokes classes detect analytic equivalence.** Two integral-slope systems with the same graded model have equal q-Stokes classes exactly when a holomorphic block unitriangular gauge on `ℂˣ` relates them ([`stokesClass_eq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/Torsor.html#TauCeti.stokesClass_eq_iff)). Birkhoff–Guenther coordinates [inject into the classes](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/Torsor.html#TauCeti.birkhoffGuentherStokesClass_injective).
- **The Birkhoff connection matrix.** A rational system that is regular singular at `0` and `∞` has the matrix `P = E_{C∞}⁻¹ M E_{C₀}` on `ℂˣ/q^ℤ` ([`BirkhoffEndpointData.connectionMatrix`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/ConnectionMatrix.html#TauCeti.RiemannSurface.MeromorphicFunction.BirkhoffEndpointData.connectionMatrix))
- **Reordering linear matrix factors.** For pairwise coprime characteristic polynomials, a product `∏(zI − Xᵢ)` has a [unique refactorization in any permuted order](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/LinearFactor/Reorder.html#Equiv.Perm.existsUnique_charmatrixProd_eq_and_charpoly_eq_of_canReorder). The refactorization is given by a rational presentation whose domain is [nonempty over an infinite field](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/LinearFactor/Reorder.html#Equiv.Perm.dom_factorReorderPresentation_nonempty).

### Notable definitions and infrastructure

- **The gap filtration of the Stokes sheaf** is [central](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/GapFiltration.html#TauCeti.StokesSection.commutator_top_gapSubgroup_le), and its successive quotients are [sheaves of horizontal Hom blocks](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Stokes/GapFiltration.html#TauCeti.isGroupExtension_stokesFiltrationIncl_stokesFiltrationToGap).
- **`Ext¹` as difference cohomology** ([`FrobeniusModuleCat.extOneAddEquivDualTensor`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/SkewLaurent/Ext/Basic.html#TauCeti.FrobeniusModuleCat.extOneAddEquivDualTensor)) identifies extensions with cocycles, driving the gap computations.
- **The right Maurer–Cartan form** ([`rightMaurerCartan`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FDeriv/MaurerCartan.html#TauCeti.rightMaurerCartan)) `Ω = (∂B)B⁻¹` of a trivializing family satisfies the Lax and zero-curvature equations. Conversely, those equations [recover the transport](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FDeriv/InverseProduct.html#IsOpen.ringInverse_mul_mul_eq_of_frame_and_lax_eqs) on a connected open set.

### Roadmap coverage

- **Layer 2** is done except that no result says maps between systems normalized to `|q| < |c| ≤ 1` are constant (§2.5).
- **Layer 0** is partial. The tensor, dual, biproduct and determinant comparisons for scalar-extension models are in place. What remains:
  - the `σ = id` case;
  - the comparisons with `EquivariantModuleCat` and with Laurent q-difference modules (§0.2a);
  - local frames;
  - transport of the singular support under `r`-shift reversal. The matrix rule [`A(q⁻¹z)⁻¹`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Matrix/Reversal/RatFunc.html#TauCeti.MatrixDifferenceSystem.reverse_obj_rescale) is already present.
- **Layer 1** is partial. It has the generic-fibre equivalence, lattice criteria, Cartan exponents, relative connections, and the meromorphic category `Q_mer` of §1.7 with base change. What remains:
  - the §1.1 comparisons;
  - lattice gluing;
  - the determinant divisor;
  - modifications (§§1.4–1.5);
  - descent (§1.6);
  - decorated groupoids (§1.7);
  - §1.8.
- **Layer 3** is partial. It has module slopes, threshold factorization and splitting for operators, pure normal forms, Galois descent and integral-slope cohomology. What remains:
  - the module slope filtration (§3.2);
  - tensor and dual slope rules;
  - rational-slope cohomology;
  - §§3.6–3.8.
- **Layer 4** is partial. Section 4.1 is in place, coefficient functor and marking action included. Sections 4.3 and 4.4 are done for integral slopes. Section 4.2 lacks representability, §4.5 lacks surjectivity, and §§4.6–4.7 are untouched.
- **Layer 5** has §5.5, the extension of maps in §5.1 and a weak annulus factorization towards §5.2. Sections 5.3–5.4 and 5.6 are untouched.
- **Layer 6** has §6.5, the §6.2 criterion, the §6.3 framing results and the core of §6.7. Sections 6.1, 6.4 and 6.6 are untouched.
- **Layer 7** has §§7.1–7.2 and the single Schlesinger step `T_i` with its inverse and uniqueness. Iterating it (§7.3) and §§7.4–7.5 remain.

## The frontier

- **Realizing Stokes classes (§4.5).** The central gap filtration and its exact sequences are in place. What remains is the `H¹` computation of the gap blocks and the successive lifting of torsors. It needs the elliptic-bundle cohomology of §3.7.
- **The slope filtration of modules (§3.2).** Threshold factorization and the splitting of cyclic quotients exist for operators. They still have to be turned into the unique filtration with pure quotients. Rational slopes in §§3.5 and 4.6 wait on it.
- **Commuting Schlesinger transformations (§7.3).** The single step is unique and preserves block triangularity, which is the ingredient for nonemptiness. Iterates on finite time ranges and path independence remain.
- **Testing gauge equivalence by connection matrices (§6.4).** In the regular singular case, the converse from `P′ = P` to a rational gauge is open.
- **Meromorphic Birkhoff factorization (§5.2).** Only the weak annulus factorization is in place. The full statement needs projective GAGA and blocks §5.4 and §6.1.
