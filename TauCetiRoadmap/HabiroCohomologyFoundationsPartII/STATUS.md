<!--tauceti-status:v1 {"roadmap":"HabiroCohomologyFoundationsPartII","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"relativeFormalEtaleLift and sphericalPerfection; both need connective E∞-ring spectra and completed spectral cotangent complexes","state":"untouched"},{"id":"Layer 1","remaining":"TraceInput, the tracePair functor and traceHabiro; waits on enhanced q-Hodge pairs and the RefinedTraceMethods comparison","state":"untouched"},{"id":"Layer 2","remaining":"exponent predicates done; quotientLift and its consequences, perfectedLiftNaive and tracePair_quasiRegular remain","state":"partial"},{"id":"Layer 3","remaining":"canonicalFramedTrace: the framed trace pair agrees with the canonical smooth pair","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 condition, isUnit_two_three and finiteEtale done; numberFieldTraceExports (§4.2) remains, needing the P_R realisation of RefinedTraceMethods §6.14","state":"partial"}],"readme_sha":"575f4554469882eaae9012333081314f56d03280c7ee555179f74830ab3fbef3","roadmap":"HabiroCohomologyFoundationsPartII","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: HabiroCohomologyFoundationsPartII

This file documents the status of the HabiroCohomologyFoundationsPartII roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the arithmetic parts of the roadmap exist so far. These are the exponent conditions of §2.1 and the trace inversion condition of §4.1, together with its finite-étale and unit lemmas. None of the nine headline theorems has begun, from relativeFormalEtaleLift and sphericalPerfection in Layer 0 to numberFieldTraceExports in Layer 4. Each one needs spectral or enhanced carriers that the tree does not yet have: connective E∞-ring spectra, THH over ku or KU, cyclonic fixed points, and enhanced q-Hodge pairs.

### Named results

- **Finite étaleness of the number-field coefficient ring.** Under the trace inversion condition, every localisation of 𝒪_F away from Δ is finite étale over every localisation of ℤ away from Δ. This is the étaleness that §4.1 asks for, stated over ℤ[1/Δ] ([TraceInversion.finiteEtale](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TraceInversion.html#TauCeti.TraceInversion.finiteEtale)).
- **2 and 3 are units of 𝒪_F[1/Δ].** Under the same condition, 2 and 3 are units in 𝒪_F[1/Δ], which is the invertibility the KU trace realisation needs ([TraceInversion.isUnit_two_three](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TraceInversion.html#TauCeti.TraceInversion.isUnit_two_three)).
- **Étaleness of rings of integers away from the discriminant.** If disc(F) divides Δ, then 𝒪_F[1/Δ] is étale over ℤ[1/Δ], and it has rank [F : ℚ] there ([etale_localizationLocalization_of_discr_dvd](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Unramified/LocalizationAway.html#NumberField.etale_localizationLocalization_of_discr_dvd), [finrank_localizationLocalization](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Unramified/LocalizationAway.html#NumberField.finrank_localizationLocalization)).
- **The E₂ exponent condition implies the E₁ condition.** This holds for all natural p and α ([E2QuotientExponent.e1QuotientExponent](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/QuotientExponent.html#TauCeti.E2QuotientExponent.e1QuotientExponent)).

### Notable definitions and infrastructure

- **The trace inversion condition**: [TraceInversion](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TraceInversion.html#TauCeti.TraceInversion) requires 0 < Δ, 6 ∣ Δ and disc(F) ∣ Δ. It is the hypothesis of every Layer 4 statement, so §4.2 can be stated against it once the realisation exists. For F = ℚ it [reduces to positivity and 6 ∣ Δ](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/TraceInversion.html#TauCeti.traceInversion_rat_iff).
- **The E₁ and E₂ quotient exponent conditions**: [E1QuotientExponent](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/QuotientExponent.html#TauCeti.E1QuotientExponent) asks for α ≥ 2 at odd p and for α even and at least 4 at p = 2. [E2QuotientExponent](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/QuotientExponent.html#TauCeti.E2QuotientExponent) asks for α ≥ 3 at odd p and for α even and at least 6 at 2. These are the hypotheses of quotientLift and of the perfected-lift statements that follow it. They are purely arithmetic: no spectrum is attached to them yet.

### Roadmap coverage

Layer 4 is partial. §4.1 is done as far as its arithmetic goes: the condition, isUnit_two_three and finiteEtale are all in place. The README's checks for ℚ(i) with Δ = 6 versus Δ = 12, for ℚ(∛2) with Δ = 108, and for Δ = 0 or −6 do not appear as documented declarations. §4.2, numberFieldTraceExports and its cyclotomic, Taylor, equalizer and naturality laws, has not started. Layer 2 is partial: only the exponent predicates of §2.1 exist, and quotientLift, perfectedLiftNaive and tracePair_quasiRegular have not begun. Layers 0, 1 and 3 are untouched. Searches for relativeFormalEtaleLift, sphericalPerfection, TraceInput, tracePair, traceHabiro and canonicalFramedTrace find nothing.

## The frontier

- **The §4.1 Checks**: record the README's boundary cases as statements. These are the failure of Δ = 0 and Δ = −6 for ℚ, the failure of Δ = 6 and success of Δ = 12 for ℚ(i), and Δ = 108 for ℚ(∛2). None of them has a spectral prerequisite. The ℚ(i) cases can use the existing [computation of the discriminant of ℚ(i)](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/WorkedExamples.html#NumberField.WorkedExamples.discr_cyclotomicField_four). The worked-examples module added alongside the condition may already cover some of them, but the documentation does not show which.
- **numberFieldTraceExports (§4.2)**: the cyclotomic reductions ρ_m and Taylor maps τ_m on P_R, and the identification of P_R with the Frobenius-twisted Taylor equalizer. This needs the realisation ε_R : H_{R/ℤ} ≅ P_R from RefinedTraceMethods §6.14 and the relative Habiro ring of HabiroRings §§5.1–5.9. The tree index has no THH or cyclonic fixed-point declarations to build P_R from.
- **quotientLift (§2.1)**: E₁- and E₂-algebra structures on T/(y₁^{α₁},…,y_r^{α_r}) under the exponent conditions. This is blocked on connective ring spectra, Eₙ-quotients and v-compatible Moore towers from StableHomotopyKTheory §§7.32 and 7.34.
- **relativeFormalEtaleLift and sphericalPerfection (§0.1)**: these need connective E∞-rings, completed spectral cotangent complexes and the spherical base data of RefinedTraceMethods §6.1.
- **tracePair and traceHabiro (§§1.2–1.3)**: these wait on the enhanced category of q-Hodge pairs from HabiroCohomologyFoundations and on the even-filtered TC⁻ comparison from RefinedTraceMethods.
