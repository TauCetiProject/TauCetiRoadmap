<!--tauceti-status:v1 {"roadmap":"CohomologyComparisons","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rational square A_inf[1/mu] to B_cris to B_dR; twist conventions of 0.4; fibre and site dictionaries 0.2-0.3; coefficient lift K to B_dR+ (0.5)","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","remaining":"cohomological uniformizer-change formula of 4.5 and all semistable, log and C_st comparisons","state":"partial"},{"id":"Layer 5","remaining":"every cohomological statement: the 5.2 torsion inequality, lattice recovery, the log exports and the Enriques and degenerating counterexamples","state":"partial"},{"id":"Layer 6","state":"unassessed"}],"readme_sha":"411e6c0b82ed15a3d5f58024115982eb0931c0e63cf354a734123a3cdb80513c","roadmap":"CohomologyComparisons","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: CohomologyComparisons

This file documents the status of the CohomologyComparisons roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Parts of three layers are in place, and all of them are algebraic. Layer 0 has the normalized specialization dictionary (§0.1) and the Kisin-map part of the Frobenius-twist conventions (§0.4). Layer 4 has the monodromy transport algebra of §4.5. Layer 5 has the truncated torsion length of §5.2 together with its checks. No comparison of actual cohomology has been proved. The README notes that the supplier libraries do not yet have the formal and rigid analytic cohomology that stating one would require.

### Named results

- **The standard dictionary is normalized**: let O be the ring of integers of a perfectoid field such as O_C, and let ε be a primitive root system. Then the maps θ, θ̃ = θ∘φ⁻¹ and Witt reduction w, the arrow A_inf → A_cris → B_dR⁺, and the periods μ and ξ on W(O♭) satisfy every normalization equation of integral p-adic Hodge theory ([`standard_isNormalized`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Specialization/Dictionary.html#TauCeti.SpecializationDictionary.standard_isNormalized)).
- **Existence of primitive root systems**: the tilt of any absolutely integrally closed domain with p ≠ 0 contains a compatible system of primitive p-power roots of unity, so the hypothesis above can always be met over O_C ([`PreTilt.exists_isPrimitiveRootSystem`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/RootSystem.html#PreTilt.exists_isPrimitiveRootSystem)).
- **Frobenius-equivariance of the Kisin map**: the map W(k)⟦u⟧ → W(R) intertwines the Witt Frobenius with the Frobenius that sends u to u^p. ([`frobenius_kisinMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/KisinMap.html#TauCeti.WittVector.frobenius_kisinMap)).
- **The monodromy-transport cocycle**: for nilpotent N, transport along c + d is the product of the transports along c and d. ([`monodromyTransport_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/Monodromy/Transport.html#TauCeti.monodromyTransport_add)).
- **Truncated torsion lengths over a DVR**: a finitely generated module over a discrete valuation ring has truncated torsion lengths n ↦ Σ min(n, eᵢ), where the eᵢ are the exponents of its torsion submodule ∏ R/ϖ^{eᵢ}. ([`exists_truncatedTorsionLength_eq_sum_min`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Torsion/TruncatedLength.html#TauCeti.IsDiscreteValuationRing.exists_truncatedTorsionLength_eq_sum_min)).

### Notable definitions and infrastructure

- **The normalization predicate** [`SpecializationDictionary.IsNormalized`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Specialization/Dictionary.html#TauCeti.SpecializationDictionary.IsNormalized) separates the equations from the data. Later layers can then use facts such as ker θ̃ = (ξ̃) and w(ξ) = p without unfolding the standard dictionary.
- **The Kisin map** [`kisinMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/KisinMap.html#TauCeti.WittVector.kisinMap) sends u to the Teichmüller lift [ϖ] and is characterized by its values on constants and on u. It has the shape of the §0.4 maps 𝔖₀ → A_inf and 𝔖₀ → W(k₀).
- **The truncated torsion length** [`truncatedTorsionLength`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Torsion/TruncatedLength.html#TauCeti.truncatedTorsionLength) is the length of M_tor/πⁿM_tor, with values in ℕ∞. It is isomorphism-invariant, additive on products, zero on torsion-free modules, and finite for finitely generated modules over a Noetherian ring of dimension at most one. Layer 5's torsion inequalities and the §5.12 counterexample are stated in terms of it.

### Roadmap coverage

Layer 0 is partial. §0.1 is done except for the separately recorded rational factorization A_inf[1/μ] → B_cris → B_dR. §0.4 has the Kisin map and its "no map W(𝔽̄_p) → ℤ_p" check, but not the Tate-twist and period conventions. Nothing is established for §§0.2, 0.3 and 0.5. Layer 4 is partial. §4.5's transport, its cocycle and the raw-to-normalized rescaling are proved, but the cohomological uniformizer-change formula and the rest of the layer are not. Layer 5 is partial. The module-theoretic part of §5.2 is done: the definition, invariance, finiteness, the DVR formula, and the checks at n = 0, on torsion-free modules, and for ℤ/p² against (ℤ/p)². Every cohomological statement in the layer is missing, including the §5.2 inequality itself. Layers 1, 2, 3 and 6 are unassessed, since the supplied material gives no evidence either way.

## The frontier

- **Rational period square for the dictionary**: the remaining piece of §0.1 is the commuting square A_inf[1/μ] → B_cris → B_dR for a primitive ε, compatible with the B_dR⁺ arrow. It needs B_cris from PadicPeriodRings §§4.1–4.3.
- **Twist conventions of §0.4**: these are t = log[ε], φ(t) = pt and Fil^r B_dR = t^r B_dR⁺. They also include the specializations ι₁ (u ↦ [π♭]^p, with Frobenius on coefficients) and ε₁ as concrete instances of the Kisin map, with the check at k₀ = 𝔽_{p²}.
- **Uniformizer-change formula (§4.5)**: the formula is ρ_{πu} = ρ_π ∘ exp(−log_K(u) N_raw) on Hyodo–Kato cohomology. The algebra is done. What remains needs the normalized Hyodo–Kato monodromy of AInfCohomology §AI.6.4 and CrystallineCohomology CR.6.
- **Integral specializations (Layer 1) and the torsion inequality (§5.2)**: Layer 1 consists of the de Rham, Hodge–Tate, Witt-crystalline, A_cris and étale specializations of the A_inf-cohomology of a proper smooth formal scheme. Those maps are needed to state the §5.2 inequality between étale and crystalline truncated torsion lengths. Both are blocked on AInfCohomology AI.4–AI.5 supplying that complex and its perfectness.
