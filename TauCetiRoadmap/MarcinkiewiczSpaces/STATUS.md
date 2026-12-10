<!--tauceti-status:v1 {"roadmap":"MarcinkiewiczSpaces","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the truncation formula (§1.3), the supremum over sets of prescribed measure (§1.4) and the checks (§1.5)","state":"partial"},{"id":"Layer 2","remaining":"the M_ψ norm comparison (§2.4), transport of fully symmetric norms (§2.2), weak L^p quasi-norm identities (§2.5), most §2.6 checks","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","remaining":"the assembled two-sided comparison of §4.1 and everything from the Grothendieck conclusions of §4.2 onward","state":"partial"}],"readme_sha":"bf1a2d2356b7b9dc4817b57b10d60f203846121a2348b40fa131313d768a3432","roadmap":"MarcinkiewiczSpaces","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: MarcinkiewiczSpaces

This file documents the status of the MarcinkiewiczSpaces roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Marcinkiewicz spaces are Banach lattices, weak Lᵖ is identified with the power-gauge Marcinkiewicz space, and the dilation-gap theory of the gauge is now in place except for the norm comparison it is meant to deliver. Layers 1, 2 and 4 are partial, and there is no evidence on the Grothendieck theory of Layer 3.

### Named results

- **Completeness of Marcinkiewicz spaces** — the Marcinkiewicz norm is fully symmetric and has the Fatou property, so M_ψ(μ) is a Banach lattice ([`instCompleteSpace…Marcinkiewicz`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz.html#TauCeti.FunctionNorm.instCompleteSpaceSubtypeAEEqFunRealMemSubmoduleSpaceMarcinkiewicz), [`hasFatouProperty_marcinkiewicz`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz.html#TauCeti.FunctionNorm.hasFatouProperty_marcinkiewicz)).
- **Weak Lᵖ as a Marcinkiewicz space** — for 1 < p, the real-interpolation norm on weak Lᵖ equals the Marcinkiewicz norm for ψ(t) = t^(1−1/p), and lies between the weak Lorentz quasi-norm and p/(p−1) times it ([`eNorm_eq_iSup_lintegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/WeakLp.html#TauCeti.WeakLp.eNorm_eq_iSup_lintegral), [`eNorm_le_mul_eLorentzNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/WeakLp.html#TauCeti.WeakLp.eNorm_le_mul_eLorentzNorm)).
- **The dilation-gap characterisation** — for a nondecreasing nonnegative gauge, a uniform lower gap is equivalent to the power bound ψ(λt) ≤ C λ^α ψ(t) with 0 < α < 1, and to a bound ∫₀ᵗ ψ(u)/u du ≤ C ψ(t) ([`hasLowerDilationGap_principal_Ioi_iff_exists_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/DilationGap.html#TauCeti.hasLowerDilationGap_principal_Ioi_iff_exists_rpow), [`hasLowerDilationGap_principal_Ioi_iff_exists_setLIntegral_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/DilationGap.html#TauCeti.hasLowerDilationGap_principal_Ioi_iff_exists_setLIntegral_le)).
- **The gauge-integral bound** — if ψ(st) ≥ c ψ(t) for all t > 0 with s, c > 1, then ∫₀ᵗ ψ(u)/u du ≤ (s − 1)c/(c − 1) · ψ(t), the constant §2.4's norm comparison needs ([`setLIntegral_Ioc_ofReal_div_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/DilationGap.html#TauCeti.setLIntegral_Ioc_ofReal_div_le)).
- **Isomorphism of atomless standard Borel measures of equal mass** — two such finite measures are isomorphic modulo null sets, which supplies the band isomorphisms of §4.1 ([`nonempty_mod0MeasureIso_of_measure_univ_eq`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/AtomlessStandardBorel.html#MeasureTheory.Measure.nonempty_mod0MeasureIso_of_measure_univ_eq)).

### Notable definitions and infrastructure

- **Function norms** ([`FunctionNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm)) each determine a solid normed lattice of a.e. classes with countable interpolation, which is complete under the Fatou property ([Riesz–Fischer](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm.completeSpace_space)). This is the order setting Kühn's and Lotz's theorems ask for.
- **Lower dilation gaps** ([`HasLowerDilationGap`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/DilationGap.html#TauCeti.HasLowerDilationGap)) are stated along an arbitrary filter, so the gap at zero, the gap at infinity and the uniform gap are one notion. For concave ψ the uniform gap [splits into the two endpoint gaps](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/DilationGap.html#TauCeti.hasLowerDilationGap_principal_Ioi_iff), which is the shape of the roadmap's interval and half-line criteria.
- **Gluing along partitions** ([`Mod0MeasureIso.ofPartitions`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Mod0MeasureIso/Partition.html#TauCeti.Mod0MeasureIso.ofPartitions)) assembles mod-zero isomorphisms on the cells of two countable partitions into one, the step that should turn band-by-band isomorphisms into the single φ of §4.1.

### Roadmap coverage

**Layer 1 is partial.** §1.1 and §1.2 are present, including monotone convergence, invariance under measure-preserving maps and band equimeasurability. §1.3 has subadditivity but not the truncation formula, and the supremum over sets of prescribed measure (§1.4) and the checks (§1.5) have not been seen. **Layer 2 is partial.** §2.1 and §2.3 are done. §2.4 is done except for the comparison ‖f‖_{M_ψ} ≤ C ‖f‖′. §2.2 lacks the transport of a fully symmetric norm to σ-finite spaces. §2.5 has the power-gauge comparison but not the distribution-function formula or the quasi-triangle inequality. §2.6 has only the power-gauge and constant-gauge checks. **Layer 3 is unassessed**: no material seen here bears on it. **Layer 4 is partial.** §4.1 has the standard Borel isomorphism, band matching and gluing along partitions, but not the two-sided comparison. §4.2 has its disjoint-transport majorant step, and nothing from the Grothendieck conclusions onward has been seen.

## The frontier

- **The Marcinkiewicz norm comparison (§2.4).** Integrate f*(u) ≤ ‖f‖′ ψ(u)/u against the gauge-integral bound to get ‖f‖_{M_ψ} ≤ ((s − 1)c/(c − 1)) ‖f‖′. Both ingredients are now present.
- **The two-sided rearrangement comparison (§4.1).** Glue the band isomorphisms into one φ of (0, γ) with a⁻¹ f ≤ f* ∘ φ ≤ a f, then obtain the induced lattice automorphism of M_ψ.
- **The truncation formula (§1.3).** ∫₀ᵗ f* = inf_c (∫ (f − c)₊ + tc). It feeds §4.2, §4.5 and §4.10.
- **Transport of fully symmetric norms (§2.2) and the remaining weak Lᵖ identities (§2.5).** These are f ↦ ρ(f*) on σ-finite spaces of total mass γ, the distribution-function form of the quasi-norm, and the 2^(1/p) quasi-triangle inequality. The rest of §2.6 checks, such as ψ(t) = min(t, 1), would follow.
- **The Grothendieck property and the Banach-lattice dual (§§3.1, 3.3).** Every Grothendieck conclusion in Layer 4 depends on them through Kühn's and Lotz's theorems. They rely on BanachSpaceTheory's Eberlein–Šmulian and Gantmacher material, and their status is not established here.
