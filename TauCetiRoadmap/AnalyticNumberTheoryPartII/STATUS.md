<!--tauceti-status:v1 {"roadmap":"AnalyticNumberTheoryPartII","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 4","remaining":"Lerch covering continuation and solvable descent, Lerch functional relations, complex Hurwitz continuation and Bernoulli values, moment comparison","state":"partial"},{"id":"Layer 5","remaining":"quotient measures and adelic GL2, double Dirichlet series, quadratic large sieve, projective cubic forms, Shintani zeta and its poles","state":"partial"},{"id":"Layer 6","remaining":"finite-adele scaling measure, the Bost-Connes algebra, KMS states and phase transition, Selberg zeta and Sarnak's determinant formula","state":"partial"}],"readme_sha":"44a739c823e79b5c84e7dc9389460964e7b555fbe17f852a9178ba2697fc7ea0","roadmap":"AnalyticNumberTheoryPartII","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: AnalyticNumberTheoryPartII

This file documents the status of the AnalyticNumberTheoryPartII roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No summit theorem is proved yet, and all three layers are partial. Layer 4 has the Barnes G-function, including its full slit-plane asymptotics, and the Lerch transcendent on its principal branch. It has nothing on the covering-space continuation, the functional relations or the continuation of the complex Hurwitz series. Layer 5 has its adelic Fourier analysis up to dilated Poisson summation, but none of its zeta functions. Layer 6 has the trigonometric Eisenstein functions and a local scaling measure, but neither the Bost–Connes system nor anything on spectral determinants.

### Named results

- **The Barnes G asymptotic expansion** — for N ≥ 1 on the slit plane, [Ln G(z+1)](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BarnesG/Asymptotic.html#TauCeti.logBarnesG_add_one_eq_add_barnesRemainder) equals its DLMF 5.17.5 expansion with Glaisher's constant plus an exact integral remainder. That remainder is bounded by the [first omitted term times sec(arg z/2)^(2N+1)](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BarnesG/Asymptotic.html#TauCeti.norm_barnesRemainder_lt), and it is [O(|z|^(−2N))](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BarnesG/Asymptotic.html#TauCeti.isBigO_barnesRemainder) in closed sectors. G itself is the [Weierstrass product](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BarnesG/Basic.html#TauCeti.barnesG), satisfying [G(z+1)=Γ(z)G(z)](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BarnesG/Basic.html#TauCeti.barnesG_add_one).
- **The principal branch of the Lerch transcendent** — [this branch](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Lerch/Principal.html#TauCeti.lerchPrincipal) is the [unique analytic extension](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Lerch/Principal.html#TauCeti.eqOn_lerchPrincipal) of the Lerch series to z off [1,∞) and c off (−∞,0]. It satisfies the [Lerch differential equation](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Lerch/Principal.html#TauCeti.mul_deriv_deriv_lerchPrincipal_right_add_mul).
- **Dilated adelic Poisson summation** — for a nondegenerate pairing on V and f in S(V_𝔸), the [Poisson formula](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/AdeleTensor/Poisson.html#TauCeti.GlobalNumberFields.tsum_comp_linearEquiv_one_tmul_eq_tsum_fourierIntegral) holds for f dilated by any g in GL(V_𝔸). It rests on the [self-duality of V_𝔸](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/PairingDual.html#TauCeti.GlobalNumberFields.adeleTensor_selfDual).
- **The adelic Riemann–Roch theorem** — the [adelic theta function](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/Theta/Basic.html#TauCeti.GlobalNumberFields.adelicTheta) satisfies Tate's [functional equation](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/Theta/Basic.html#TauCeti.GlobalNumberFields.adelicTheta_riemannRoch_selfDual).
- **Eisenstein generation of ℚ[ℚ/ℤ]** — the first trigonometric Eisenstein functions [generate the rational group algebra of ℚ/ℤ](https://taucetiproject.org/docs/TauCeti/NumberTheory/BostConnes/TrigonometricEisenstein.html#TauCeti.BostConnes.adjoin_range_firstEisenstein).

### Notable definitions and infrastructure

- The [Schwartz–Bruhat space of V_𝔸](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/AdeleTensor/SchwartzBruhat.html#TauCeti.GlobalNumberFields.adeleTensorSchwartzBruhat) is defined, together with the self-dual measures, including the local [self-dual measure of a pairing](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AddChar/PairingSelfDual.html#AddChar.pairingSelfDualMeasure). They fix the normalizations for the cubic zeta integral, and transforms on V_𝔸 now [factor over the places](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/AdeleTensor/Places.html#TauCeti.GlobalNumberFields.fourierIntegral_baseChange_finprod_adeleTensorProj).
- The [Haar measure on the ideles](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Ideles/Haar.html#TauCeti.GlobalNumberFields.ideleHaar) and the [local Tate zeta integral](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Basic.html#TauCeti.TateZeta.localZetaIntegral) are in place. The integral converges and is holomorphic at real, complex and finite places, and has a [meromorphic local functional equation](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Continuation.html#TauCeti.TateZeta.exists_meromorphic_localZetaIntegral_functional_equation). Most of §5.3j is therefore available. However, this idele measure gives Ô^× mass one, not the different-twisted normalization the README fixes.
- The [cubic algebra of a binary cubic form](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/Basic.html#Cubic.CubicAlgebra) has [the form's discriminant](https://taucetiproject.org/docs/TauCeti/Algebra/CubicAlgebra/Basic.html#Cubic.CubicAlgebra.discr_basis). This is the free case of the cubic parametrization.

### Roadmap coverage

All three layers are partial.

- **Layer 4.** Done:
  - §§4.1–4.3, including the full asymptotics of Barnes G.
  - §4.13.
  - §4.4 and §4.6 on the principal branch.
  - The series comparisons of §§4.7–4.8.

  Not begun:
  - the covering continuation and solvable descent (§§4.5, 4.17);
  - the Lerch functional relations (§§4.9–4.11);
  - the complex Hurwitz continuation and its Bernoulli values (§§4.12, 4.16);
  - the moment comparison (§4.14).
- **Layer 5.** Done:
  - §§5.3f–5.3h, Poisson summation dilated by GL(V_𝔸) included.
  - §5.4, §5.15 and §5.17.
  - The character orthogonality of §5.1.
  - The free case of §5.5.

  Most of §5.3j exists, up to normalization, and the large sieve has groundwork. Untouched:
  - the quotient measures and GL₂ theory of §§5.3k–5.3n;
  - the double Dirichlet series;
  - projective cubic forms;
  - Shintani zeta functions and their poles.
- **Layer 6.** Done:
  - §6.3, and §§6.26 and 6.31.
  - The generation half of §6.37.
  - The local half of §6.2.

  The Bost–Connes algebra, its KMS states and the whole spectral-determinant branch are untouched.

## The frontier

- **Quotient measures and adelic GL₂ (§§5.3k–5.3l)** — the uniqueness of the quotient measure on H\G, and then the Iwasawa decomposition and Haar measure of GL₂(𝔸_F). Before §5.3l uses the idele measure, it has to be matched to §5.3j's normalization.
- **Complex Hurwitz continuation by subtraction (§4.12a)** — the [complex Hurwitz series](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/ComplexHurwitzSeries.html#TauCeti.complexHurwitzSeries) and its [Gamma-integral representation](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/ComplexHurwitzSeries.html#TauCeti.complexHurwitzSeries_eq_integral) exist. The subtracted integrals, their continuation to ℂ and the Bernoulli values at nonpositive integers remain.
- **Lerch continuation on a covering (§4.5)** — the principal branch supplies the base germ. The covering construction needs UniversalCovers.
- **Quadratic large sieve (§5.29)** — the [reciprocity matrix](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Dyadic/Reciprocity.html#TauCeti.quadraticReciprocityMatrix), [Heath-Brown's Poisson formula](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/JacobiSymbol/Poisson.html#SchwartzMap.tsum_pnat_jacobiSym_mul_eq_gaussSum_mul_tsum_fourier) and a [swap bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/JacobiSymbol/LargeSieve.html#Finset.jacobiSymL2OpNormSq_le_two_mul_swap) are in place. The dyadic recursion of Heath-Brown's Theorem 1 remains.
- **The finite-adele scaling measure (§6.2)** — the [local β-scaling measure](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/ScalingMeasure.html#TauCeti.scalingDensity) exists. What remains is its restricted product over the primes using §5.3f, and the rational scaling law.
