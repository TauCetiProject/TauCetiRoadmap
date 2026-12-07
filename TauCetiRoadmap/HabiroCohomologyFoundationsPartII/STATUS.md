<!--tauceti-status:v1 {"roadmap":"HabiroCohomologyFoundationsPartII","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"relativeFormalEtaleLift and sphericalPerfection; both need connective E∞-ring spectra and completed spectral cotangent complexes","state":"untouched"},{"id":"Layer 1","remaining":"TraceInput, the tracePair functor and traceHabiro; waits on enhanced q-Hodge pairs and the RefinedTraceMethods comparison","state":"untouched"},{"id":"Layer 2","remaining":"exponent predicates done; quotientLift and its consequences, perfectedLiftNaive and tracePair_quasiRegular remain","state":"partial"},{"id":"Layer 3","remaining":"canonicalFramedTrace: the framed trace pair agrees with the canonical smooth pair","state":"untouched"},{"id":"Layer 4","remaining":"TraceInversion and isUnit_two_three, then numberFieldTraceExports","state":"untouched"}],"readme_sha":"fd05dec1609132297fa380d73c3a97cfa687fea24986f7bc457f42322cad9638","roadmap":"HabiroCohomologyFoundationsPartII","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: HabiroCohomologyFoundationsPartII

This file documents the status of the HabiroCohomologyFoundationsPartII roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is at its very start. The only work so far is the arithmetic exponent conditions of §2.1, which say when a higher-power quotient should admit a spherical E₁- or E₂-lift. None of the nine headline theorems has begun, from relativeFormalEtaleLift and sphericalPerfection in Layer 0 to numberFieldTraceExports in Layer 4. Each one needs spectral or enhanced carriers (connective E∞-ring spectra, enhanced q-Hodge pairs, cyclonic spectra) that the roadmap's own signatures file records as absent.

### Notable definitions and infrastructure

- **The E₁ and E₂ quotient exponent conditions**: [E1QuotientExponent](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/QuotientExponent.html#TauCeti.E1QuotientExponent) asks for α ≥ 2 at odd p and for α even and at least 4 at p = 2. [E2QuotientExponent](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/QuotientExponent.html#TauCeti.E2QuotientExponent) asks for α ≥ 3 at odd p and for α even and at least 6 at 2. These are the hypotheses of quotientLift and of the downstream framed, identity-cover and perfected lift statements, and of perfectedLiftNaive_higherPowers. They come with [the implication E₂ ⇒ E₁](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/QuotientExponent.html#TauCeti.E2QuotientExponent.e1QuotientExponent) for all natural p and α. There are also characterisations such as [e1QuotientExponent_iff](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Spectra/QuotientExponent.html#TauCeti.e1QuotientExponent_iff), which separate the 2-primary case from the rest. They are arithmetic only: no spectrum or algebra structure is attached to them yet.

### Roadmap coverage

Layer 2 is partial. Only the exponent predicates of §2.1 exist. quotientLift and its three consequences, the perfected-lift criterion perfectedLiftNaive (§2.2) and the quasi-regular comparison tracePair_quasiRegular (§2.3) have not started. Layers 0, 1, 3 and 4 are untouched: nothing has landed for completed relative spherical lifting, for trace inputs and the trace-pair functor or its Habiro descent, for the framed smooth comparison, or for the number-field specialisations.

## The frontier

- **The trace inversion condition (§4.1)**: TraceInversion F Δ (0 < Δ, 6 ∣ Δ and disc(F) ∣ Δ) and its lemma isUnit_two_three, which says 2 and 3 are units in 𝒪_F[1/Δ]. This is the other README predicate that can be stated against Mathlib's number-field discriminant and localisation API, and it has no spectral prerequisite.
- **The README Checks for the exponent predicates**: these are concrete instances, for example α = 5 fails E₁ at 2 and α = 7 fails E₂ at 2. The landed characterisation lemmas should decide them directly. The available material does not show whether they are recorded as separate statements.
- **quotientLift (§2.1)**: E₁- and E₂-T-algebra structures on T/(y₁^{α₁},…,y_r^{α_r}) under the exponent conditions. This is blocked on connective ring spectra, Eₙ-algebra quotients and Burklund's v-compatible Moore towers, which come from StableHomotopyKTheory §§7.32 and 7.34.
- **relativeFormalEtaleLift and sphericalPerfection (§0.1)**: spherical lifting of p-completely formally étale algebras without finite presentation, and the E∞-map from S_A to the lift of the δ-perfection of A. These need connective E∞-rings, completed spectral cotangent complexes and the marked spherical base data of RefinedTraceMethods §6.1.
- **tracePair and traceHabiro (§§1.2–1.3)**: making the trace q-Hodge pair functorial on TraceInput and applying Habiro descent. This waits on the enhanced category of q-Hodge pairs from HabiroCohomologyFoundations and on the even-filtered TC⁻ comparison from RefinedTraceMethods.
