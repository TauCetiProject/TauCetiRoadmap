<!--tauceti-status:v1 {"roadmap":"MarcinkiewiczSpaces","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the truncation formula (§1.3), the supremum over sets of prescribed measure (§1.4) and the checks (§1.5)","state":"partial"},{"id":"Layer 2","remaining":"dilation gaps and the gauge integral (§2.4), transport of fully symmetric norms (§2.2), weak L^p quasi-norm identities (§2.5) and the checks (§2.6)","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","remaining":"the assembled two-sided comparison of §4.1 and everything from the Grothendieck conclusions of §4.2 onward","state":"partial"}],"readme_sha":"98ce364bc875e8b1f402eb0d27ddf0d8e34bc0ae4585025f59e9a8195c404533","roadmap":"MarcinkiewiczSpaces","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: MarcinkiewiczSpaces

This file documents the status of the MarcinkiewiczSpaces roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Marcinkiewicz spaces are now Banach lattices, and weak Lᵖ is identified with the power-gauge Marcinkiewicz space. Layer 1 lacks the truncation formula and §1.4, Layer 4 has its first transport lemmas, the dilation-gap analysis has not started, and there is no evidence on Layer 3.

### Named results

- **Completeness of Marcinkiewicz spaces** — the Marcinkiewicz norm is fully symmetric and has the Fatou property, so M_ψ(μ) is a Banach lattice ([`instCompleteSpace…Marcinkiewicz`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz.html#TauCeti.FunctionNorm.instCompleteSpaceSubtypeAEEqFunRealMemSubmoduleSpaceMarcinkiewicz), [`hasFatouProperty_marcinkiewicz`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz.html#TauCeti.FunctionNorm.hasFatouProperty_marcinkiewicz)).
- **Weak Lᵖ as a Marcinkiewicz space** — for 1 < p, the real-interpolation norm on weak Lᵖ equals the Marcinkiewicz norm for ψ(t) = t^(1−1/p). It is bounded below by the weak Lorentz quasi-norm and above by p/(p−1) times it ([`eNorm_eq_iSup_lintegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/WeakLp.html#TauCeti.WeakLp.eNorm_eq_iSup_lintegral), [`eLorentzNorm_le_eNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/WeakLp.html#TauCeti.WeakLp.eLorentzNorm_le_eNorm), [`eNorm_le_mul_eLorentzNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/WeakLp.html#TauCeti.WeakLp.eNorm_le_mul_eLorentzNorm)).
- **The Riesz–Fischer theorem for function norms** — a function norm with the Fatou property cuts out a complete space ([`completeSpace_space`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm.completeSpace_space)).
- **Subadditivity of the integrated rearrangement** — ∫₀ᵗ (f + g)* ≤ ∫₀ᵗ f* + ∫₀ᵗ g*, now for arbitrary functions, by passing to a measurable majorant with the same rearrangement ([`lintegral_decreasingRearrangement_add_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/DecreasingRearrangement.html#MeasureTheory.Measure.lintegral_decreasingRearrangement_add_le)).
- **Isomorphism of atomless standard Borel measures of equal mass** — two such finite measures are isomorphic modulo null sets, which supplies the band isomorphisms §4.1 needs ([`nonempty_mod0MeasureIso_of_measure_univ_eq`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/AtomlessStandardBorel.html#MeasureTheory.Measure.nonempty_mod0MeasureIso_of_measure_univ_eq)).

### Notable definitions and infrastructure

- **Function norms** ([`FunctionNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm)) each determine a solid normed lattice of a.e. classes with countable interpolation, the order hypothesis of Kühn's and Lotz's theorems.
- **Full symmetry** ([`IsFullySymmetric`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/FullySymmetric.html#TauCeti.FunctionNorm.IsFullySymmetric)) means that the norm is monotone under domination of integrated rearrangements. It gives [rearrangement invariance](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/FullySymmetric.html#TauCeti.FunctionNorm.IsFullySymmetric.map_eq_of_eqOn) and is the hypothesis of the Layer 4 transfer.
- **The Marcinkiewicz norm** ([`marcinkiewicz`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz.html#TauCeti.FunctionNorm.marcinkiewicz)) sup_t ψ(t)⁻¹ ∫₀ᵗ f* is a function norm. It comes with the bounds ∫₀ᵗ f* ≤ ‖f‖ ψ(t) and t f*(t) ≤ ‖f‖ ψ(t).

### Roadmap coverage

**Layer 1 is partial.** §1.1 includes monotone convergence, preservation of directed suprema and invariance under measure-preserving maps. §1.2 is present in the band form of equimeasurability, together with ∫₀ⁿ f* ↑ ∫ f dμ. §1.3 has subadditivity but not the truncation formula. The supremum over sets of prescribed measure (§1.4) and the checks (§1.5) have not been seen.

**Layer 2 is partial.** §2.1 and §2.3 are done. §2.2 has the definition of full symmetry and rearrangement invariance, but not the transport of a fully symmetric norm from (0, γ) to σ-finite spaces. §2.5 has the comparison of weak Lᵖ with M_ψ for the power gauge. The distribution-function formula and quasi-triangle inequality are not established here. The dilation gaps and gauge integral (§2.4) and the checks (§2.6) are untouched.

**Layer 3 remains unassessed**, since no material seen here bears on it.

**Layer 4 is partial.** §4.1 has the standard Borel isomorphism, band matching and rearrangement invariance, but not the assembled two-sided comparison. §4.2 has its disjoint-transport majorant step. A σ-finite factorisation lemma is also present, with no stated target in the roadmap. The Grothendieck conclusions in §§4.2–4.12 have not been seen.

## The frontier

- **Dilation gaps and the gauge integral (§2.4).** This is concave real analysis on ψ: the gap equivalences, the bound on ∫₀ᵗ ψ(u)/u du, and the comparison ‖f‖_{M_ψ} ≤ C ‖f‖'. For the power gauge, the weak Lᵖ comparison already gives the constant p/(p−1).
- **The truncation formula (§1.3).** ∫₀ᵗ f* = inf_c (∫ (f − c)₊ + tc). It feeds §4.2, §4.5 and §4.10.
- **The two-sided rearrangement comparison (§4.1).** Patch the band isomorphisms into one φ of (0, γ) with a⁻¹ f ≤ f* ∘ φ ≤ a f, then obtain the induced lattice automorphism of M_ψ.
- **Transport of fully symmetric norms (§2.2) and the weak Lᵖ quasi-norm identities (§2.5).** These are f ↦ ρ(f*) on σ-finite spaces of total mass γ, the distribution-function form, and the 2^(1/p) quasi-triangle inequality.
- **The Grothendieck property and the Banach-lattice dual (§§3.1, 3.3).** These are prerequisites for Kühn's and Lotz's theorems and hence for every Grothendieck conclusion in Layer 4. They depend on BanachSpaceTheory's Eberlein–Šmulian and Gantmacher material, and their status is not established here.
