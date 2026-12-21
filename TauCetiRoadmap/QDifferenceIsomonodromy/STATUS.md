<!--tauceti-status:v1 {"roadmap":"QDifferenceIsomonodromy","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"σ = id (§0.1), tensor/dual/determinant model comparisons and the ℂ[ε]/(ε²) check (§0.2), local frames and r-shift reversal (§0.3), valuation continuity","state":"partial"},{"id":"Layer 1","remaining":"tensor, dual, determinant and pullback comparisons for §1.1; lattices, Smith type, modifications and relative theory (§§1.2–1.8)","state":"partial"},{"id":"Layer 2","remaining":"constant systems E_C (§2.3), bundles V_B (§2.1), assembled regular singular reduction and the §2.5 equivalence","state":"partial"},{"id":"Layer 3","remaining":"module slopes and slope filtration (§§3.1–3.3), rational slopes and the pure Ext¹ formula (§3.5), Laurent models and elliptic bundles (§§3.6–3.8)","state":"partial"},{"id":"Layer 4","remaining":"summation gauges F_c (§4.3), representability and rational slopes (§4.2), marked types (§4.1), Stokes sheaf and classification (§§4.4–4.7)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"time transport, q-zero curvature, gluing with pole bounds and continuous-time equations (§§6.1–6.4, 6.6–6.7)","state":"partial"},{"id":"Layer 7","remaining":"reordering of d factors with rationality (§7.1), gauge shifts, commuting transformations and q-Schlesinger equations (§§7.2–7.5)","state":"partial"}],"readme_sha":"e53a932f2cf9397bf4007250197d7b6a95abcbb84bc274e3a015597dec1e4ea0","roadmap":"QDifferenceIsomonodromy","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: QDifferenceIsomonodromy

This file documents the status of the QDifferenceIsomonodromy roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is nearly complete. Layers 1, 2, 3, 4, 6 and 7 are partial: Layer 1 has its generic-fibre equivalence, Layer 4 has the Birkhoff–Guenther normal form for integral slopes, Layer 6 has the parametric constant reduction of §6.5, and Layer 7 has its linear-factor algebra. Slopes of modules are still undefined, and Layer 5 has not begun.

### Named results

- **The cyclic vector theorem** — a finite-dimensional difference module has a vector whose first `n` iterates under `Φ` form a basis ([`FrobeniusModuleCat.exists_cyclicVector`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/CyclicVector.html#TauCeti.FrobeniusModuleCat.exists_cyclicVector)).
- **`Ext¹` as difference cohomology** — for `N` projective over the base, `Ext¹(N, M)` is the first difference cohomology of `N^∨ ⊗ M` ([`FrobeniusModuleCat.extOneAddEquivDualTensor`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/SkewLaurent/Ext/Basic.html#TauCeti.FrobeniusModuleCat.extOneAddEquivDualTensor)).
- **Convergent constant reduction, with parameters** — a contracting, nonresonant analytic system with invertible constant term has a unique normalized convergent gauge from that constant ([`AnalyticAt.exists_comp_mul_mul_eq_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DilationEquation/ConstantReduction/Basic.html#AnalyticAt.exists_comp_mul_mul_eq_mul)). The gauge also [varies holomorphically over a complex manifold](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DilationEquation/ConstantReduction/Manifold.html#Filter.Eventually.exists_mdifferentiableOn_constantReductionFamily).
- **The Birkhoff–Guenther normal form** — for integral slopes, a block upper triangular system with graded diagonal has a unique unitriangular gauge to a unique normal form with upper blocks in degrees `−μⱼ ≤ ℓ < −μᵢ` ([`meromorphicGerms.existsUnique_birkhoffGuenther`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/BirkhoffGuenther.html#TauCeti.meromorphicGerms.existsUnique_birkhoffGuenther)). Its parameter space has [dimension `Σ r_m r_n (n − m)`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/BirkhoffGuenther.html#TauCeti.meromorphicGerms.finrank_birkhoffGuentherParam_eq_sum_weighted_slope_gaps).
- **The generic-fibre equivalence** — rational difference connections on an integral scheme with an automorphism are equivalent to finite-dimensional difference modules over its function field ([`RationalDifferenceConnection.genericFiberEquivalence`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/Basic.html#TauCeti.AlgebraicGeometry.RationalDifferenceConnection.genericFiberEquivalence)), and in particular on [`ℙ¹` with `z ↦ qz`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/DifferenceConnection/ProjectiveLine.html#TauCeti.AlgebraicGeometry.projectiveLine.qDifferenceEquivalence).

### Notable definitions and infrastructure

- **Regular singularity** ([`FrobeniusModuleCat.IsRegularSingular`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/RegularSingular.html#TauCeti.FrobeniusModuleCat.IsRegularSingular)) means having a stable holomorphic lattice. It is equivalent to the gauge condition and closed under the usual operations, so the §2.5 equivalence will be stated for this class.
- **Admissible directions** ([`IsAdmissibleDirection`](https://taucetiproject.org/docs/TauCeti/Analysis/Meromorphic/DifferenceEquation/Admissible.html#TauCeti.IsAdmissibleDirection)) exclude only finitely many classes modulo `q^ℤ`. Together with the holomorphic block-equation solver on `ℂˣ`, they supply the inputs for the summation gauges `F_c` of §4.3.
- **Newton slope multiplicities of skew Laurent operators** ([`SkewMonoidAlgebra.newtonSlopeMultiplicity`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NewtonPolygon/SkewLaurent/Basic.html#SkewMonoidAlgebra.newtonSlopeMultiplicity)) add under products. Over Laurent series, operators also factor uniquely at a Newton vertex. This is the operator-level input for module slopes.

### Roadmap coverage

- **Layer 0** is partial but close to done. The missing pieces are:
  - the `σ = id` case;
  - the tensor, dual and determinant model comparisons, and the `ℂ[ε]/(ε²)` check;
  - local frames and the `r`-shift reversal formula;
  - a separate statement of valuation continuity.
- **Layer 1** is partial. §1.1 has the equivalence and the `ℙ¹` case, but not the tensor, dual, determinant and pullback comparisons. §§1.2–1.8 are untouched.
- **Layer 2** is partial. §2.2 is done, including the elliptic freedom in fundamental solutions. §2.1 lacks the bundles `V_B`, and §2.4 has shearing and nonresonant reduction but not their assembly. §2.5 lacks the equivalence. §2.3 has only the matrix functional calculus [`Matrix.scalarOn`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PrimaryFunction/ScalarOn.html#Matrix.scalarOn).
- **Layer 3** is partial.
  - §3.5 covers every integral slope.
  - §3.4 has descent with its tensor, exactness and twist compatibilities.
  - §3.1 is at the operator level only.
  - §§3.2–3.3 and 3.6–3.8 are untouched.
- **Layer 4** is partial. It has §4.2 for integral slopes and the §4.3 inputs; §§4.1 and 4.4–4.7 are untouched.
- **Layer 6** is partial: §6.5 is done, and the rest is untouched.
- **Layer 7** is partial. Two-factor reordering via the Sylvester equation is [in the tree](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Sylvester.html#Matrix.existsUnique_charmatrix_mul_charmatrix_eq), as is the right factor from kernel lines.
- **Layer 5** is untouched.

## The frontier

- **Summation gauges `F_c` (§4.3).** Build the unique meromorphic unipotent gauge from `A₀` to `A_U` for each admissible direction, then check its pole bounds and its independence of the representative. All the inputs are present.
- **Slopes of modules (§3.1).** Define `r_M(μ)` from a cyclic presentation and prove that it does not depend on the presentation. Then prove `Σ r_M(μ) = rank M` and the degree formula. The slope filtration, rational slopes in §3.5 and §4.1 all wait on this.
- **Assembling regular singular reduction (§§2.4–2.5).** Combine shearing with nonresonant reduction, including Jordan blocks, and prove the equivalence with constant systems.
- **Constant systems `E_C` (§2.3).** Use `Matrix.scalarOn` with `e_c` on eigenspaces and `exp(ℓ_q log C_u)` on the unipotent part.
- **Completing §1.1 and §7.1.** §1.1 needs the tensor, dual, determinant and pullback comparisons for connections. §7.1 needs reordering of `d` factors, with rationality on a Zariski-open set.
