<!--tauceti-status:v1 {"roadmap":"DirichletPadicLFunctions","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.3 smoothed Mellin kernel, §0.5 Dedekind and GL1 normalization, §0.6 Iwasawa logarithm","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"f7a0cf4427c5bfeb156235c686ce10940d622cd62ec9c210d5497b4ee22043a5","roadmap":"DirichletPadicLFunctions","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: DirichletPadicLFunctions

This file documents the status of the DirichletPadicLFunctions roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Half of Layer 0 is done. The normalized Mellin continuation, the Bernoulli kernel and the common algebraic special value −B_{k,χ}/k are proved, so the complex side of "L-values at nonpositive integers are algebraic" is in place. The smoothed kernel, the Dedekind and GL₁ normalization and the Iwasawa logarithm are not yet proved. Nothing p-adic has begun: no measure, analytic branch, Gamma function or Eisenstein family has landed.

### Named results

- **Dirichlet L-values at the nonpositive integers** — for every Dirichlet character χ and k ≥ 1, L(χ, 1 − k) = −B_{k,χ}/k, with the generalized Bernoulli number in the library's convention ([`DirichletCharacter.LFunction_one_sub_natCast`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LFunction/NonpositiveIntegers.html#DirichletCharacter.LFunction_one_sub_natCast)).
- **The complex image of the algebraic special value** — for a character with values in a ℚ-algebra R and a ℚ-algebra map R → ℂ, the complex L-value at 1 − k is the image of the algebraic value. This is the roadmap's §0.4 signature, and it lets p-adic interpolation use the same scalar ([`DirichletCharacter.algebraicDirichletValue_complex`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/LFunction/NonpositiveIntegers.html#DirichletCharacter.algebraicDirichletValue_complex)).
- **Hurwitz zeta at the nonpositive integers** — ζ(−k, x) = −B_{k+1}(x)/(k + 1) for x ∈ (0, 1]; the corresponding formula for L-functions of periodic sequences mod N is also proved ([`HurwitzZeta.hurwitzZeta_neg_nat_of_mem_Ioc`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HurwitzZeta/Values.html#HurwitzZeta.hurwitzZeta_neg_nat_of_mem_Ioc), [`ZMod.LFunction_neg_nat`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/HurwitzZeta/Values.html#ZMod.LFunction_neg_nat)).
- **The normalized Mellin continuation** — if f is smooth on [0, ∞) and all its derivatives decay exponentially, M(f, s)/Γ(s) extends to an entire function with value (−1)ⁿ f⁽ⁿ⁾(0) at −n ([`TauCeti.exists_normalizedMellinContinuation`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/NormalizedContinuation.html#TauCeti.exists_normalizedMellinContinuation)).
- **The Mellin transform of the Bernoulli kernel** — the normalized transform of t/(eᵗ − 1) is the entire function equal to s ζ(s + 1) for s ≠ 0 and to 1 at s = 0, the residue of ζ at 1 ([`TauCeti.bernoulliKernel_normalizedMellin`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/BernoulliKernel.html#TauCeti.bernoulliKernel_normalizedMellin)).

### Notable definitions and infrastructure

- **The algebraic Dirichlet value** −B_{k,χ}/k of a character with values in any ℚ-algebra ([`DirichletCharacter.algebraicDirichletValue`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/GeneralizedBernoulli.html#DirichletCharacter.algebraicDirichletValue)). It commutes with coefficient maps and carries the Euler factors for level raising and imprimitive characters, which lets later layers compare complex and p-adic values through one number field.
- **The normalized Mellin continuation** as a function in its own right, defined by coherent shifted formulas rather than a totalized quotient, together with the class of smooth, exponentially decaying functions it applies to ([`TauCeti.normalizedMellinContinuation`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/NormalizedContinuation.html#TauCeti.normalizedMellinContinuation), [`TauCeti.IsSmoothExpDecay`](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/NormalizedContinuation.html#TauCeti.IsSmoothExpDecay)). The smoothed kernel of §0.3 will be fed into it next.
- **The Bernoulli kernel** t/(eᵗ − 1), total on ℝ with value 1 at 0, real analytic and with [derivatives at 0 equal to the Bernoulli numbers](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/BernoulliKernel.html#TauCeti.iteratedDeriv_bernoulliKernel_zero) ([`TauCeti.bernoulliKernel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LSeries/RiemannZeta/BernoulliKernel.html#TauCeti.bernoulliKernel)).

### Roadmap coverage

In Layer 0, §0.1 (normalized Mellin continuation), §0.2 (Bernoulli kernel) and §0.4 (generalized Bernoulli comparison, with conductors, parity and naturality) are done. §0.3 (the smoothed kernel), §0.5 (Dedekind and GL₁ normalization) and §0.6 (the Iwasawa logarithm) are not proved, so Layer 0 is partial. Layers 1 to 5 are untouched: no smoothing measure, tame measure, p-adic L-function, Morita Gamma or Eisenstein family has landed. Some boundary analysis on the unit circle has landed: the logarithmic series on the closed disc, the sawtooth series and the argument of 1 − e^{iθ}. It touches the complex value at s = 1 in §3.4, but none of that section's targets are proved.

## The frontier

- **The smoothed Mellin kernel (§0.3)** — define h_a from β(t) − β(at) and prove its derivative formula (1 − a^{n+1})B_{n+1}/(n + 1) and the cocycle. Then prove that its normalized continuation is (1 − a^{1−s})ζ(s), with value log a at 1. The Mellin continuation and Bernoulli kernel it needs are now in place, which makes this the nearest target.
- **The Iwasawa logarithm (§0.6)** — the Iwasawa decomposition for finite extensions of Q_p and for C_p, existence and uniqueness of the logarithm with log_p(p) = 0, and the norm–trace law. The addition law of the series comes from PadicFunctionalAnalysis §4.5. ColemanIntegration and Layers 3–5 depend on this.
- **The arithmetic smoothing measure (§§1.1–1.2)** — the coefficient recurrence for F_a and the moments μ_a(x^k) = (1 − a^{k+1})B_{k+1}/(k + 1). This is the first p-adic step. It consumes ColemanPowerSeries §§2.10–2.10a and IntegralIwasawaTheory §5.0, whose state is not established here.
- **The Dedekind and GL₁ normalization (§0.5)** — comparing the completed GL₁ L-function with the Dedekind zeta function and its residue near 1. This needs AutomorphicLFunctionsAndLocalFactors AL.1.
- **The complex value at s = 1 (§3.4)** — L(θ, 1) as a Gauss-weighted sum of logarithms of 1 − ε^a, and its transcendence. The principal-phase computation is available, but the proof integrates the finite Gauss kernel of Layer 2, and transcendence uses Baker's theorem from DiophantineApproximationAndTranscendence.
