<!--tauceti-status:v1 {"roadmap":"AnalyticNumberTheoryPartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 4","remaining":"Lerch covering continuation and solvable descent, Lerch functional relations, complex Hurwitz continuation beyond the kernel and Bernoulli values, moment comparison","state":"partial"},{"id":"Layer 5","remaining":"quotient measures and adelic GL2, double Dirichlet series, quadratic large sieve, projective cubic forms, Shintani zeta and its poles","state":"partial"},{"id":"Layer 6","remaining":"finite-adele scaling measure, the Bost-Connes algebra, KMS states and phase transition, Selberg zeta and Sarnak's determinant formula","state":"partial"}],"readme_sha":"a9cb9f28dd2f9a24791bce099e01c8f7ad80cf869a63f372ed7bc8cdec692464","roadmap":"AnalyticNumberTheoryPartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: AnalyticNumberTheoryPartII

This file documents the status of the AnalyticNumberTheoryPartII roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No summit theorem is proved yet, and all three layers are partial. Layer 4 has the Barnes G-function with its full slit-plane asymptotics, the Lerch transcendent on its principal branch, and the first analytic step of the complex Hurwitz continuation. It has none of the covering-space continuation or the functional relations. Layer 5 has its adelic Fourier analysis up to dilated Poisson summation, but none of its zeta functions. Layer 6 has the trigonometric Eisenstein functions and a local scaling measure, but neither the Bost–Connes system nor anything on spectral determinants.

### Named results

- **The Barnes G asymptotic expansion** — for N ≥ 1 on the slit plane, [Ln G(z+1)](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BarnesG/Asymptotic.html#TauCeti.logBarnesG_add_one_eq_add_barnesRemainder) equals its DLMF 5.17.5 expansion with Glaisher's constant plus an exact integral remainder. The remainder is [bounded by the first omitted term times sec(arg z/2)^(2N+1)](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BarnesG/Asymptotic.html#TauCeti.norm_barnesRemainder_lt) and is [O(|z|^(−2N))](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/BarnesG/Asymptotic.html#TauCeti.isBigO_barnesRemainder) in closed sectors.
- **The principal branch of the Lerch transcendent** — [this branch](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Lerch/Principal.html#TauCeti.lerchPrincipal) is the [unique analytic extension](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Lerch/Principal.html#TauCeti.eqOn_lerchPrincipal) of the Lerch series to z off [1,∞) and c off (−∞,0], and it satisfies the [Lerch differential equation](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/Lerch/Principal.html#TauCeti.mul_deriv_deriv_lerchPrincipal_right_add_mul).
- **Dilated adelic Poisson summation** — for a nondegenerate pairing on V and f in S(V_𝔸), the [Poisson formula](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/AdeleTensor/Poisson.html#TauCeti.GlobalNumberFields.tsum_comp_linearEquiv_one_tmul_eq_tsum_fourierIntegral) holds for f dilated by any g in GL(V_𝔸). It rests on the [self-duality of V_𝔸](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/PairingDual.html#TauCeti.GlobalNumberFields.adeleTensor_selfDual).
- **The adelic Riemann–Roch theorem** — the [adelic theta function](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/Theta/Basic.html#TauCeti.GlobalNumberFields.adelicTheta) satisfies Tate's [functional equation](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/Theta/Basic.html#TauCeti.GlobalNumberFields.adelicTheta_riemannRoch_selfDual).
- **Eisenstein generation of ℚ[ℚ/ℤ]** — the first trigonometric Eisenstein functions [generate the rational group algebra of ℚ/ℤ](https://taucetiproject.org/docs/TauCeti/NumberTheory/BostConnes/TrigonometricEisenstein.html#TauCeti.BostConnes.adjoin_range_firstEisenstein).

### Notable definitions and infrastructure

- The [Schwartz–Bruhat space of V_𝔸](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/AdeleTensor/SchwartzBruhat.html#TauCeti.GlobalNumberFields.adeleTensorSchwartzBruhat) and the self-dual measures fix the normalizations for the cubic zeta integral. Transforms on V_𝔸 [factor over the places](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Adeles/Fourier/AdeleTensor/Places.html#TauCeti.GlobalNumberFields.fourierIntegral_baseChange_finprod_adeleTensorProj). At real places, partial transforms for a pairing are [automorphisms of Schwartz space](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Pairing/PartialFourier.html#LinearMap.BilinForm.schwartzPartialFourierFstCLE).
- The [Haar measure on the ideles](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Ideles/Haar.html#TauCeti.GlobalNumberFields.ideleHaar) and the [local Tate zeta integral](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Basic.html#TauCeti.TateZeta.localZetaIntegral) give most of §5.3j, including a [meromorphic local functional equation](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/TateZeta/Continuation.html#TauCeti.TateZeta.exists_meromorphic_localZetaIntegral_functional_equation). The idele measure gives Ô^× mass one, however, not the different-twisted normalization the README fixes.
- The [Hurwitz kernel](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/ComplexHurwitz/Kernel.html#TauCeti.hurwitzKernel) te^(−ct)/(1−e^(−t)) has its Bernoulli expansion on |t| < 2π and a [Taylor remainder bound that is uniform in c](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/ComplexHurwitz/Kernel.html#TauCeti.exists_norm_hurwitzKernelRemainder_le). These are the estimates the subtraction method of §4.12a needs.

### Roadmap coverage

All three layers are partial.

- **Layer 4.** Done: §§4.1–4.3 (Barnes G with full asymptotics), §4.13, §4.4 and §4.6 on the principal branch, the series comparisons of §§4.7–4.8, and the kernel Taylor-remainder step of §4.12a. Not begun:
  - the covering continuation and solvable descent (§§4.5, 4.17);
  - the Lerch functional relations (§§4.9–4.11);
  - the moment comparison (§4.14).

  The Hurwitz continuation and its Bernoulli values (§§4.12, 4.16) are still open beyond the kernel.
- **Layer 5.** Done: §§5.3f–5.3h (Poisson dilated by GL(V_𝔸) included), §5.4, §5.15, §5.17, the character orthogonality of §5.1, and the free case of §5.5. Most of §5.3j exists, up to normalization, and the large sieve has groundwork. Untouched: the quotient measures and GL₂ theory of §§5.3k–5.3n, the double Dirichlet series, projective cubic forms, and the Shintani zeta functions and their poles.
- **Layer 6.** Done: §6.3, §§6.26 and 6.31, the generation half of §6.37, and the local half of §6.2. The Bost–Connes algebra, its KMS states and the whole spectral-determinant branch are untouched.

## The frontier

- **Complex Hurwitz continuation by subtraction (§§4.12a, 4.16)** — the [Gamma-integral representation](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/ComplexHurwitz/Series.html#TauCeti.complexHurwitzSeries_eq_integral) of the [complex Hurwitz series](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/ComplexHurwitz/Series.html#TauCeti.complexHurwitzSeries) and the uniform kernel remainder are in place. Still to come: joint holomorphy of the subtracted integrals, gluing of the H_M, the residue at s = 1, and the values −B_{m+1}(c)/(m+1).
- **Quotient measures and adelic GL₂ (§§5.3k–5.3l)** — first the uniqueness of the quotient measure on H\G, then the Iwasawa decomposition and Haar measure of GL₂(𝔸_F). Before §5.3l can use the idele measure, it has to be matched to §5.3j's normalization.
- **Lerch continuation on a covering (§4.5)** — the principal branch supplies the base germ. The covering construction needs UniversalCovers.
- **Quadratic large sieve (§5.29)** — the [reciprocity matrix](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/Dyadic/Reciprocity.html#TauCeti.quadraticReciprocityMatrix), [Heath-Brown's Poisson formula](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/JacobiSymbol/Poisson.html#SchwartzMap.tsum_pnat_jacobiSym_mul_eq_gaussSum_mul_tsum_fourier) and a [swap bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/LegendreSymbol/JacobiSymbol/LargeSieve.html#Finset.jacobiSymL2OpNormSq_le_two_mul_swap) are in place. The dyadic recursion of Heath-Brown's Theorem 1 remains.
- **The finite-adele scaling measure (§6.2)** — the [local β-scaling measure](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/ScalingMeasure.html#TauCeti.scalingDensity) exists. Its restricted product over the primes, built with §5.3f, and the rational scaling law remain.
