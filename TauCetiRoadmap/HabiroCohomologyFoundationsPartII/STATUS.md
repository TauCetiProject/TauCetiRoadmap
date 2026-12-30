<!--tauceti-status:v1 {"roadmap":"HabiroCohomologyFoundationsPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"relativeFormalEtaleLift and sphericalPerfection; both need connective E∞-ring spectra and completed spectral cotangent complexes","state":"untouched"},{"id":"Layer 1","remaining":"TraceInput, the tracePair functor and traceHabiro; waits on enhanced q-Hodge pairs and the RefinedTraceMethods comparison","state":"untouched"},{"id":"Layer 2","remaining":"exponent predicates done; quotientLift and its consequences, perfectedLiftNaive and tracePair_quasiRegular remain","state":"partial"},{"id":"Layer 3","remaining":"canonicalFramedTrace: the framed trace pair agrees with the canonical smooth pair","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 condition and lemmas done, Checks not yet documented; numberFieldTraceExports (§4.2) needs the P_R realisation of RefinedTraceMethods §6.14","state":"partial"}],"readme_sha":"575f4554469882eaae9012333081314f56d03280c7ee555179f74830ab3fbef3","roadmap":"HabiroCohomologyFoundationsPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: HabiroCohomologyFoundationsPartII

This file documents the status of the HabiroCohomologyFoundationsPartII roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** So far only the arithmetic parts of the roadmap exist. These are the exponent conditions of §2.1 and the trace inversion condition of §4.1, with its finite-étale and unit lemmas, now joined by the pure cubic discriminant behind the ℚ(∛2) check. None of the nine headline theorems has begun, from relativeFormalEtaleLift and sphericalPerfection in Layer 0 to numberFieldTraceExports in Layer 4. Each one needs spectral or enhanced carriers that the tree does not have: connective E∞-ring spectra, THH over ku or KU, cyclonic fixed points, and enhanced q-Hodge pairs.

### Named results

- **Finite étaleness of the number-field coefficient ring.** Under the trace inversion condition, every localisation of 𝒪_F away from Δ is finite étale over ℤ[1/Δ]. This is the étaleness that §4.1 asks for ([TraceInversion.finiteEtale](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TraceInversion.html#TauCeti.TraceInversion.finiteEtale)).
- **2 and 3 are units of 𝒪_F[1/Δ].** This is the invertibility that the KU trace realisation needs ([TraceInversion.isUnit_two_three](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TraceInversion.html#TauCeti.TraceInversion.isUnit_two_three)).
- **Étaleness of rings of integers away from the discriminant.** If disc(F) divides Δ, then 𝒪_F[1/Δ] is étale over ℤ[1/Δ], of rank [F : ℚ] ([etale_localizationLocalization_of_discr_dvd](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Unramified/LocalizationAway.html#NumberField.etale_localizationLocalization_of_discr_dvd)).
- **The discriminant of a pure cubic field.** Let m ≠ ±1 be squarefree. A cube root of m generates the ring of integers exactly when m² ≢ 1 (mod 9) ([adjoin_int_eq_top_iff_of_pow_three_eq](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Index/PureCubic.html#TauCeti.NumberField.adjoin_int_eq_top_iff_of_pow_three_eq)). The discriminant is then −27m² ([discr_eq_of_pow_three_eq_of_not_modEq](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Index/PureCubic.html#TauCeti.NumberField.discr_eq_of_pow_three_eq_of_not_modEq)), and otherwise it is −3m². For ℚ(∛2) this gives −108, the value the cubic check needs.
- **The E₂ exponent condition implies the E₁ condition**, for all natural p and α ([E2QuotientExponent.e1QuotientExponent](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/QuotientExponent.html#TauCeti.E2QuotientExponent.e1QuotientExponent)).

### Notable definitions and infrastructure

- **The trace inversion condition**: [TraceInversion](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TraceInversion.html#TauCeti.TraceInversion) asks for 0 < Δ, 6 ∣ Δ and disc(F) ∣ Δ. Every Layer 4 statement takes it as a hypothesis, so §4.2 can be stated against it once the realisation exists.
- **The E₁ and E₂ quotient exponent conditions**: [E1QuotientExponent](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/QuotientExponent.html#TauCeti.E1QuotientExponent) and [E2QuotientExponent](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/QuotientExponent.html#TauCeti.E2QuotientExponent) are the hypotheses of quotientLift and of the perfected-lift statements that follow it. They are purely arithmetic, and no spectrum is attached to them yet.
- **Minimal polynomials of radicals**: an n-th root of a squarefree non-unit integer m has [minimal polynomial Xⁿ − m](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Minpoly.html#TauCeti.NumberField.minpoly_int_eq_X_pow_sub_C). This gives the number-field checks a uniform way to handle fields such as ℚ(∛2).

### Roadmap coverage

Layer 4 is partial. In §4.1 the condition, isUnit_two_three and finiteEtale are in place, and every discriminant the Checks use is now available: the one for ℚ(i) and, through the pure cubic formula, the one for ℚ(∛2). The Checks themselves do not appear as documented declarations. These are ℚ with Δ = 6, 1, 0 and −6, ℚ(i) with Δ = 6 versus 12, and ℚ(∛2) with Δ = 108. The trace-inversion examples module documents only an irreducibility instance for X³ − 2. §4.2, numberFieldTraceExports with its cyclotomic, Taylor, equalizer and naturality laws, has not started. Layer 2 is partial: the exponent predicates of §2.1 exist, but quotientLift, perfectedLiftNaive and tracePair_quasiRegular do not. Layers 0, 1 and 3 are untouched. Searches of the tree index for relativeFormalEtaleLift, sphericalPerfection, TraceInput, tracePair, traceHabiro and canonicalFramedTrace find nothing.

## The frontier

- **The §4.1 Checks**: record the boundary cases as statements. These are the failure of Δ = 1, 0 and −6 for ℚ, the failure of Δ = 6 and success of Δ = 12 for ℚ(i), and Δ = 108 for ℚ(∛2). The [discriminant of ℚ(i)](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/WorkedExamples.html#NumberField.WorkedExamples.discr_cyclotomicField_four) and the generic pure cubic discriminant already supply the arithmetic, and no spectral input is needed.
- **numberFieldTraceExports (§4.2)**: the cyclotomic reductions ρ_m and Taylor maps τ_m on P_R, and the identification of P_R with the Frobenius-twisted Taylor equalizer. This needs the realisation ε_R : H_{R/ℤ} ≅ P_R from RefinedTraceMethods §6.14, and the tree index has no THH or cyclonic fixed-point declarations to build P_R from.
- **quotientLift (§2.1)**: E₁- and E₂-algebra structures on T/(y₁^{α₁},…,y_r^{α_r}) under the exponent conditions. This is blocked on connective ring spectra, Eₙ-quotients and the v-compatible Moore towers of StableHomotopyKTheory §§7.32 and 7.34.
- **relativeFormalEtaleLift and sphericalPerfection (§0.1)**: these need connective E∞-rings, completed spectral cotangent complexes and the spherical base data of RefinedTraceMethods §6.1.
- **tracePair and traceHabiro (§§1.2–1.3)**: these wait on the enhanced category of q-Hodge pairs from HabiroCohomologyFoundations and on the even-filtered TC⁻ comparison from RefinedTraceMethods.
