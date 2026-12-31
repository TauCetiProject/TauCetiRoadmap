<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsSU2MatrixElements","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"eulerLaplacian, rightCasimir_euler, leftCasimir_euler and eulerLaplacian_matrixElement (§4.3)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"comparison with SpecialFunctionsLegendre harmonics (§6.1); sphereLaplacian (§6.2); surface measure, H_l and L²(S²) decomposition (§6.3)","state":"partial"}],"readme_sha":"230cc0a9f692085d4eb811e04248483c5129ea1ef3bcbad9dab89dc577bdc234","roadmap":"SpecialFunctionsSU2MatrixElements","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: SpecialFunctionsSU2MatrixElements

This file documents the status of the SpecialFunctionsSU2MatrixElements roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2, 3 and 5 are done. Layer 4 is done except for the Casimir in Euler angles (§4.3). Layer 6 has the spherical harmonics as matrix elements and the Gel'fand pair (SU(2), T). Its Laplacians and its harmonic analysis on `L²(S²)` have not begun.

### Named results

- **The Plancherel formula on SU(2)**: for `f ∈ L²(SU(2))`, `∫ |f|² = Σ_{j,m',m} (2j + 1) |∫ f conj D^j_{m'm}|²` ([`hasSum_plancherel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/MatrixElement/Orthogonality.html#TauCeti.SU2.hasSum_plancherel)).
- **The addition theorem for Legendre polynomials**: `P_l(cos β₁ cos β₂ − sin β₁ sin β₂ cos α) = Σ_m (−1)^m cos(mα) d^l_{m0}(β₁) d^l_{m0}(β₂)` for all real angles, read off the group law ([`legendre_addition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/Addition.html#TauCeti.SU2.legendre_addition)).
- **The differential equation of Wigner's `d^j`**: `d'' + cot β d' − (m'² + m² − 2m'm cos β)/sin² β · d = −j(j+1) d` on `(0, π)` ([`wignerSmallD_ode`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/ODE.html#TauCeti.SU2.wignerSmallD_ode)). It comes with the first-order recurrence in the column index and the generating function.
- **The rotation law of spherical harmonics**: for unit `x`, `Y_l^m(R(g)⁻¹x) = Σ_{m'} D^l_{m'm}(g) Y_l^{m'}(x)` ([`sphericalHarmonic_rotation`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/SphericalHarmonic.html#TauCeti.SU2.sphericalHarmonic_rotation)). Behind it, the columns and rows of `D^l` are spherical harmonics.
- **The zonal spherical functions of (SU(2), T)**: (SU(2), T) is a Gel'fand pair. A continuous bi-`T`-invariant `φ` with `φ(1) = 1` is an eigenfunction of convolution by every continuous bi-`T`-invariant function exactly when `φ = P_l(cos β)` for some `l` ([`exists_eq_matrixElement_iff_mconvolution_eq_smul`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/GelfandPair.html#TauCeti.SU2.exists_eq_matrixElement_iff_mconvolution_eq_smul)).

### Notable definitions and infrastructure

- **The matrix element** ([`matrixElement`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/MatrixElement/Basic.html#TauCeti.SU2.matrixElement)) is `D^j_{m'm}` in Edmonds's convention, on the unitary model, so Schur orthogonality and Peter–Weyl apply to it directly. There is now also [the matrix form](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/MatrixElement/Basic.html#TauCeti.SU2.repMatrix) `D(g)`, which is unitary and multiplicative. The ODE arguments run through it.
- **The spherical harmonic** ([`sphericalHarmonic`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/SphericalHarmonic.html#TauCeti.SU2.sphericalHarmonic)) is DLMF's `Y_l^m` with the Condon–Shortley phase, as a polynomial on `ℝ³`. Together with the north-pole orbit, which is all of `S²` and identifies it with `SU(2)/T`, it is the entry point to Layer 6.
- **The left and right Casimirs** ([`rightCasimir`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/MatrixElement/Casimir.html#TauCeti.SU2.rightCasimir)) act on functions on SU(2), and every matrix element is an eigenfunction with eigenvalue `−j(j+1)`. The Euler-angle Laplacian of §4.3 has to start from them.

### Roadmap coverage

**Layers 1, 2, 3 and 5 are done.**
- Layer 1 has the Euler coordinates, the Haar measure in Euler angles and the unitary model.
- Layer 2 is complete now that [the Gegenbauer form](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/Gegenbauer.html#TauCeti.SU2.wignerSmallD_eq_gegenbauer) has landed.
- Layer 3 is complete now that [the `L²` expansion of class functions in characters](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Character/Expansion.html#TauCeti.SU2.hasSum_integral_mul_conj_character_smul) has landed, for square-integrable class functions. Jacobi orthogonality at integral parameters is a special case of [the general Jacobi orthogonality relation](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Jacobi/Orthogonality.html#Polynomial.integral_jacobi_mul_jacobi_jacobiMeasure). The roadmap's derivation of it from the orthogonality of the `d^j`, a check on the Jacobi-form constants, has not been written.
- Layer 5 has the characters and the Krawtchouk polynomials.

**Layer 4** has §4.1, all of §4.2, and the fields and Casimirs of §4.3 with their eigenvalue. It lacks `eulerLaplacian` and the Euler-angle forms of both Casimirs.

**Layer 6 is partial.**
- §6.4 is done.
- §6.1 is done except for the comparison with SpecialFunctionsLegendre's spherical harmonics.
- §6.2 (`sphereLaplacian`, `eulerLaplacian_sphere`) has not begun.
- §6.3 (the surface measure in polar coordinates, the irreducible spaces `H_l`, the decomposition of `L²(S²)`) has not begun.

## The frontier

- **The Casimir in Euler angles (§4.3).** `eulerLaplacian`, `rightCasimir_euler`, `leftCasimir_euler` and `eulerLaplacian_matrixElement` remain. They need the three fields solved in Euler coordinates on `0 < β < π`. With the differential equation of `d^j` in hand, `eulerLaplacian_matrixElement` also has a direct route.
- **The surface measure of `S²` in polar coordinates (§6.3).** `lintegral_toSphere_eq_setLIntegral_spherePoint` and its Bochner form remain. They need the change of variables `(r, θ, φ) ↦ r · spherePoint θ φ`, and [`spherePoint`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Sphere/SphericalCoordinates.html#TauCeti.spherePoint) now exists.
- **The comparison with SpecialFunctionsLegendre (§6.1).** No lemma identifies `sphericalHarmonic l i (spherePoint θ φ)` with that roadmap's `Y_{l,i−l}(θ, φ)` yet. Still, [the value in spherical coordinates](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/SphericalHarmonic.html#TauCeti.SU2.sphericalHarmonic_spherePoint) is proved.
- **The sphere Laplacian (§6.2).** This means `sphereLaplacian` and the identification with `eulerLaplacian` on functions independent of `γ`. It waits on `eulerLaplacian`.
- **`L²(S²)` as a sum of the irreducibles `H_l` (§6.3).** The group-side inputs are in: the rotation law, orthogonality of right `T`-invariant functions to the columns `m ≠ 0`, and completeness of the matrix elements. The surface-measure comparison and the comparison of §6.1 are still missing.
