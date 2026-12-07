<!--tauceti-status:v1 {"roadmap":"AnalyticNumberTheoryPartII","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 4","remaining":"Lerch covering continuation and solvable descent, Lerch functional relations, complex Hurwitz continuation, Barnes G asymptotics, moment comparison","state":"partial"},{"id":"Layer 5","remaining":"GL(V_A)-dilated Poisson, multiplicative and GL2 measures, double Dirichlet series, quadratic large sieve, projective cubic forms, Shintani zeta and poles","state":"partial"},{"id":"Layer 6","remaining":"finite-adele scaling measure, the Bost-Connes algebra, KMS states and phase transition, Selberg zeta and Sarnak's determinant formula","state":"partial"}],"readme_sha":"65b420fa2df6cf9647b1f4b59a569416666722a55352cf200da4ad8d9619b977","roadmap":"AnalyticNumberTheoryPartII","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: AnalyticNumberTheoryPartII

This file documents the status of the AnalyticNumberTheoryPartII roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three layers are partial, and no summit theorem is proved. Layer 4 has the Lerch transcendent on its principal branch, the Barnes G-function and the zeta-moment constants, but not the covering-space continuation or any continuation of the complex Hurwitz series. Layer 5 now has most of its adelic Fourier analysis, up to Poisson summation, but none of its zeta functions. Layer 6 has the trigonometric Eisenstein functions and a local scaling measure, but not the Bost–Connes system and nothing on spectral determinants.

### Named results

- **The principal branch of the Lerch transcendent** — the [principal branch](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Lerch/Principal.html#TauCeti.lerchPrincipal) is the [unique analytic extension](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Lerch/Principal.html#TauCeti.eqOn_lerchPrincipal) of the [Lerch series](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Lerch/Series.html#TauCeti.lerchSeries) to z off [1,∞) and c off (−∞,0]. It satisfies the [Lerch differential equation](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Lerch/Principal.html#TauCeti.mul_deriv_deriv_lerchPrincipal_right_add_mul) (z∂_z+c)∂_cΦ=−sΦ, and zΦ(z,n,1) is [the polylogarithm](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Lerch/Comparison.html#TauCeti.polylog_eq_mul_lerchSeries_one_right).
- **Adelic Poisson summation** — for a nondegenerate pairing on a vector space V over a number field and a Schwartz–Bruhat function f on V_𝔸, [Σ f̂(v) = Σ f(v)](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/AdeleTensor/Poisson.html#TauCeti.GlobalNumberFields.tsum_fourierIntegral_one_tmul) over v in V. It rests on the [self-duality of V_𝔸](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/PairingDual.html#TauCeti.GlobalNumberFields.adeleTensor_selfDual) and on V_𝔸/V having [volume one](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/AdeleTensor/Haar.html#MeasureTheory.IsAddFundamentalDomain.adeleTensorSelfDualHaar_eq_one).
- **The adelic Riemann–Roch theorem** — the [adelic theta function](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/Theta.html#TauCeti.GlobalNumberFields.adelicTheta) satisfies Tate's [functional equation](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/Theta.html#TauCeti.GlobalNumberFields.adelicTheta_riemannRoch_selfDual) θ_f(c) = ‖c‖⁻¹θ_f̂(c⁻¹), up to the boundary terms f̂(0) and f(0).
- **The Barnes G-function** — [`barnesG`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BarnesG/Basic.html#TauCeti.barnesG) is defined by its Weierstrass product. It is entire, satisfies [G(z+1)=Γ(z)G(z)](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BarnesG/Basic.html#TauCeti.barnesG_add_one) away from z=0, and vanishes to [order n+1 at −n](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BarnesG/Basic.html#TauCeti.analyticOrderAt_barnesG_neg_natCast).
- **Eisenstein generation of ℚ[ℚ/ℤ]** — the first trigonometric Eisenstein functions [generate the rational group algebra of ℚ/ℤ](https://taucetiproject.org/docs/TauCeti/NumberTheory/BostConnes/TrigonometricEisenstein.html#TauCeti.BostConnes.adjoin_range_firstEisenstein).

### Notable definitions and infrastructure

- The [self-dual measure on the adeles](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/SelfDualHaar.html#TauCeti.GlobalNumberFields.adeleSelfDualHaar) and the [Schwartz–Bruhat space of V_𝔸](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/AdeleTensor/SchwartzBruhat.html#TauCeti.GlobalNumberFields.adeleTensorSchwartzBruhat) fix the normalizations for the binary-cubic zeta integral. Factorization over the places and [partial transforms](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/AdeleTensor/Partial.html#TauCeti.GlobalNumberFields.adeleTensorPartialFourier_adeleTensorPartialFourier) are both available.
- The [cubic algebra of a binary cubic form](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/Basic.html#Cubic.CubicAlgebra) has [the form's discriminant](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/Basic.html#Cubic.CubicAlgebra.discr_basis). [Every algebra with a basis 1, ω, θ](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/Normalization.html#Module.Basis.exists_cubicAlgebra_algEquiv) is of this form. This is the free case of the cubic parametrization.
- The 16×16 [quadratic reciprocity matrix](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Dyadic/Reciprocity.html#TauCeti.quadraticReciprocityMatrix) is an [involution](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Dyadic/Reciprocity.html#TauCeti.quadraticReciprocityMatrix_mul_self). With the [odd quadratic twist](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Quadratic/OddTwist.html#DirichletCharacter.oddQuadraticTwist), it is the coefficient data for the quadratic double Dirichlet series.

### Roadmap coverage

All three layers are partial.

- **Layer 4.** Done:
  - §4.1, §4.2 and §4.13.
  - §4.4 and §4.6 on the principal branch.
  - The series comparisons of §§4.7–4.8.
  - §4.3, except the slit-plane asymptotic expansion.

  Not begun: the covering continuation and solvable descent (§§4.5, 4.17), the Lerch functional relations (§§4.9–4.11), the complex Hurwitz continuation and its Bernoulli values (§§4.12, 4.16), and the moment comparison (§4.14).
- **Layer 5.** Done:
  - §5.3f.
  - §5.3g.
  - §5.3h, except Poisson summation dilated by a general element of GL(V_𝔸).
  - §5.4, §5.15 and §5.17.
  - The character orthogonality of §5.1.
  - The free case of §5.5.

  There is groundwork for the large sieve. Untouched: the double Dirichlet series and their continuation, the multiplicative measures and GL₂ theory of §§5.3j–5.3n, local zeta integrals, Shintani zeta functions and their poles.
- **Layer 6.** Done: §6.3, §§6.26 and 6.31, the generation half of §6.37, and the local half of §6.2. The Bost–Connes algebra, its KMS states and the whole spectral-determinant branch are untouched.

## The frontier

- **Dilated Poisson summation on V_𝔸 (§5.3h)** — the general g ∈ GL(V_𝔸) form, Σf(gξ)=|det g|⁻¹Σf̂(g*ξ). The lattice sums already converge [locally uniformly in g](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/AdeleTensor/UniformConvergence.html#TauCeti.GlobalNumberFields.continuous_tsum_comp_linearEquiv_add_one_tmul), and the scalar idele case is done.
- **Multiplicative measures and local zeta integrals (§5.3j)** — the self-dual additive measures are fixed, so the idelic measures d^×x_v and Tate's local integrals are next. After them come the quotient measures and GL₂ of §§5.3k–5.3l.
- **Lerch continuation on a covering (§4.5)** — the principal branch now supplies the base germ. The covering construction itself needs UniversalCovers.
- **Quadratic large sieve (§5.29)** — the reciprocity matrix, [Heath-Brown's Poisson formula](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/JacobiSymbol/Poisson.html#SchwartzMap.tsum_pnat_jacobiSym_mul_eq_gaussSum_mul_tsum_fourier) and a [swap bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/JacobiSymbol/LargeSieve.html#Finset.jacobiSymL2OpNormSq_le_two_mul_swap) for the Jacobi operator norm are in place. The dyadic reciprocity/duality recursion of Theorem 1 remains.
- **The finite-adele scaling measure (§6.2)** — the [local β-scaling measure](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/ScalingMeasure.html#TauCeti.scalingDensity) and its scaling law exist. What remains is to take their restricted product over the primes using §5.3f and to prove the rational scaling law.
