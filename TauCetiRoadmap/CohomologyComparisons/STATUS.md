<!--tauceti-status:v1 {"roadmap":"CohomologyComparisons","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rational square A_inf[1/mu] to B_cris to B_dR; twist conventions of 0.4; fibre and site dictionaries 0.2-0.3; coefficient lift K to B_dR+ (0.5)","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","remaining":"cohomological uniformizer-change formula of 4.5 and all semistable, log and C_st comparisons","state":"partial"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"}],"readme_sha":"68c2ef0167a219e84385100b4617cee5119a0866e66d95aa33ccedb03ae60e7b","roadmap":"CohomologyComparisons","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: CohomologyComparisons

This file documents the status of the CohomologyComparisons roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Of Layer 0, the normalized specialization dictionary (§0.1) is in place, along with the Kisin-map part of the Frobenius-twist conventions (§0.4). Layer 4 has the purely algebraic monodromy transport of §4.5. Nothing in the supplied material shows any comparison of actual cohomology. The roadmap notes that its supplier libraries do not yet have the formal and rigid analytic cohomology needed even to state one.

### Named results

- **The standard dictionary is normalized** — for the ring of integers O of a perfectoid field such as O_C and a primitive root system ε, the maps θ, θ̃ = θ∘φ⁻¹ and Witt reduction w, the arrow A_inf → A_cris → B_dR⁺ and the periods μ, ξ on W(O♭) satisfy every normalization equation of integral p-adic Hodge theory ([`standard_isNormalized`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Specialization/Dictionary.html#TauCeti.SpecializationDictionary.standard_isNormalized)).
- **Existence of primitive root systems** — the tilt of any absolutely integrally closed domain with p ≠ 0 contains a compatible system of primitive p-power roots of unity, so the hypothesis above can always be met over O_C ([`PreTilt.exists_isPrimitiveRootSystem`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/RootSystem.html#PreTilt.exists_isPrimitiveRootSystem)).
- **Frobenius-equivariance of the Kisin map** — the map W(k)⟦u⟧ → W(R) intertwines the Witt Frobenius with the Frobenius that sends u to u^p ([`frobenius_kisinMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/KisinMap.html#TauCeti.WittVector.frobenius_kisinMap)).
- **Fontaine's θ on the Kisin map** — composed with θ, the Kisin map becomes evaluation of power series at the untilt ϖ♯ ([`fontaineTheta_comp_kisinMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/KisinMap.html#TauCeti.WittVector.fontaineTheta_comp_kisinMap)).
- **The monodromy-transport cocycle** — for nilpotent N, transport along c + d is the product of the transports along c and d. This is the algebraic form of the uniformizer-change cocycle ([`monodromyTransport_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/Monodromy/Transport.html#TauCeti.monodromyTransport_add)).

### Notable definitions and infrastructure

- **The normalization predicate** [`SpecializationDictionary.IsNormalized`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Specialization/Dictionary.html#TauCeti.SpecializationDictionary.IsNormalized) separates the equations from the data. Later layers can then use facts such as ker θ̃ = (ξ̃) and w(ξ) = p without unfolding the standard dictionary.
- **The Kisin map** [`kisinMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/KisinMap.html#TauCeti.WittVector.kisinMap) sends u to the Teichmüller lift [ϖ]. It is characterized by its values on constants and on u, and modulo ϖ it reduces to evaluation at u = 0. This is the shape of the maps 𝔖₀ → A_inf and 𝔖₀ → W(k₀) that §0.4 fixes for lattice recovery.
- **Adic evaluation of power series** [`PowerSeries.adicEval₂Hom`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Evaluation.html#PowerSeries.adicEval₂Hom) evaluates R⟦X⟧ at a topologically nilpotent element of an adically complete ring. It comes with a uniqueness theorem and underlies the Kisin map.

### Roadmap coverage

Layer 0 is partial. §0.1 is done apart from the separately recorded rational factorization A_inf[1/μ] → B_cris → B_dR, which the material here does not show. §0.4 has the Kisin map and its "no map W(𝔽̄_p) → ℤ_p" check, but not the Tate-twist and period conventions. Nothing is established for §§0.2, 0.3 and 0.5. Layer 4 is partial: §4.5's definition of transport, its identity cases, the cocycle, and the raw-to-normalized rescaling for all ramification indices are proved. The cohomological uniformizer-change formula, and everything else in the layer, are not. For Layers 1, 2, 3, 5 and 6 the supplied material gives no evidence either way, so they are unassessed. Each of them compares cohomology of formal or rigid analytic spaces, which the README says cannot yet be stated against the pinned libraries.

## The frontier

- **Rational period square for the dictionary** — the remaining piece of §0.1 is the commuting square A_inf[1/μ] → B_cris → B_dR for a primitive ε, compatible with the B_dR⁺ arrow. It needs B_cris from PadicPeriodRings §§4.1–4.3.
- **Twist conventions of §0.4** — t = log[ε], φ(t) = pt, Fil^r B_dR = t^r B_dR⁺, and the specializations ι₁ (u ↦ [π♭]^p with Frobenius on coefficients) and ε₁ as concrete instances of the Kisin map, including the check at k₀ = 𝔽_{p²}.
- **Canonical coefficient lift K → B_dR⁺ (§0.5)** — the unique continuous lift for complete discretely valued K with perfect residue field, together with the refinement cocycle for chosen lifts on affinoids.
- **Uniformizer-change formula (§4.5)** — ρ_{πu} = ρ_π ∘ exp(−log_K(u) N_raw) on Hyodo–Kato cohomology. The algebra is done. What remains needs AInfCohomology §AI.6.4's normalized Hyodo–Kato monodromy and CrystallineCohomology CR.6.
- **Integral specializations (Layer 1)** — the de Rham, Hodge–Tate, Witt-crystalline, A_cris and étale specializations of A_inf-cohomology of a proper smooth formal scheme. These are blocked on AInfCohomology AI.4–AI.5 supplying that complex and its perfectness.
