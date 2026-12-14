<!--tauceti-status:v1 {"roadmap":"MarcinkiewiczSpaces","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the supremum over sets of prescribed measure (§1.4) and the atom and infinite-mass checks of §1.5","state":"partial"},{"id":"Layer 2","remaining":"the M_ψ norm comparison (§2.4), transport of fully symmetric norms (§2.2), weak Lᵖ quasi-norm identities (§2.5), most §2.6 checks","state":"partial"},{"id":"Layer 3","remaining":"c₀ characterisation and separable reduction (§3.1), dual lattice structure, order continuity, AL/AM duality and Kakutani, §§3.7–3.10","state":"partial"},{"id":"Layer 4","remaining":"the M_ψ lattice automorphism of §4.1 and everything from the Grothendieck conclusions of §4.2 onward","state":"partial"}],"readme_sha":"bf1a2d2356b7b9dc4817b57b10d60f203846121a2348b40fa131313d768a3432","roadmap":"MarcinkiewiczSpaces","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: MarcinkiewiczSpaces

This file documents the status of the MarcinkiewiczSpaces roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Marcinkiewicz spaces are Banach lattices, and weak Lᵖ is identified with the Marcinkiewicz space of the power gauge. The dilation-gap theory of the gauge and the rearrangement comparison of §4.1 are done. The Grothendieck theory of Layer 3 has its definition, its permanence under quotients and complements, and the sub-2 criterion for weak nullity of disjoint sequences. All four layers are partial, and no Marcinkiewicz space has yet been proved Grothendieck.

### Named results

- **Completeness of Marcinkiewicz spaces.** The Marcinkiewicz norm is fully symmetric and has the Fatou property, so M_ψ(μ) is a Banach lattice ([`instCompleteSpace…Marcinkiewicz`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm/Marcinkiewicz.html#TauCeti.FunctionNorm.instCompleteSpaceSubtypeAEEqFunRealMemSubmoduleSpaceMarcinkiewicz)).
- **Weak Lᵖ as a Marcinkiewicz space.** For 1 < p, the real-interpolation norm on weak Lᵖ is the Marcinkiewicz norm for ψ(t) = t^(1−1/p), and it is within a factor p/(p−1) of the weak Lorentz quasi-norm ([`eNorm_eq_iSup_integratedDecreasingRearrangement`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/WeakLp.html#TauCeti.WeakLp.eNorm_eq_iSup_integratedDecreasingRearrangement), [`eNorm_le_mul_eLorentzNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/WeakLp.html#TauCeti.WeakLp.eNorm_le_mul_eLorentzNorm)).
- **The dilation-gap characterisation.** A uniform lower gap of the gauge is equivalent to a power bound ψ(λt) ≤ C λ^α ψ(t) with 0 < α < 1. Under such a gap, ∫₀ᵗ ψ(u)/u du ≤ (s − 1)c/(c − 1) · ψ(t) ([`hasLowerDilationGap_principal_Ioi_iff_exists_rpow`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/DilationGap.html#TauCeti.hasLowerDilationGap_principal_Ioi_iff_exists_rpow), [`setLIntegral_Ioc_ofReal_div_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/DilationGap.html#TauCeti.setLIntegral_Ioc_ofReal_div_le)).
- **Comparison with the rearrangement.** Take a positive, almost everywhere finite function with finite positive superlevel sets. After a measure-preserving isomorphism modulo null sets, it is within any factor a > 1 of its rearrangement ([`exists_mod0MeasureIso_compare_decreasingRearrangement`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/DecreasingRearrangement/Band/Gluing.html#MeasureTheory.Measure.exists_mod0MeasureIso_compare_decreasingRearrangement)).
- **Weak nullity of disjoint sequences.** Suppose disjoint pairs in a Banach lattice satisfy ‖u + v‖ ≤ β max(‖u‖, ‖v‖) with β < 2. Then norm-bounded disjoint sequences are weakly null ([`tendsto_toWeakSpace_zero_of_disjoint_sum_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/DisjointSumWeakNull.html#TauCeti.tendsto_toWeakSpace_zero_of_disjoint_sum_bound)).

### Notable definitions and infrastructure

- **Function norms** ([`FunctionNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm)) each cut out a solid normed lattice with countable interpolation. That lattice is [complete under the Fatou property](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm.completeSpace_space), which is the order setting that Kühn's and Lotz's theorems ask for.
- **The Grothendieck property** ([`IsGrothendieck`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/Grothendieck.html#TauCeti.IsGrothendieck)) passes to [surjective images between Banach spaces](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Dual/Grothendieck.html#TauCeti.IsGrothendieck.of_surjective) and to complemented subspaces. These are the permanence results the transfer of §4.11 relies on.
- **The Riesz–Kantorovich positive part** ([`StrongDual.posPart`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/PositiveDual.html#StrongDual.posPart)) writes [every bounded functional as a difference of positive ones](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Order/PositiveDual.html#StrongDual.exists_eq_sub_positive). This is the first step toward the dual Banach lattice of §3.3.

### Roadmap coverage

- **Layer 1 is partial.**
  - Done: §§1.1–1.3, including the [truncation formula](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/DecreasingRearrangement.html#MeasureTheory.Measure.integratedDecreasingRearrangement_eq_iInf_lintegral_sub), and the indicator checks of §1.5.
  - Not found: the supremum over sets of prescribed measure (§1.4) and the atom and infinite-mass checks of §1.5.
- **Layer 2 is partial.**
  - Done: §2.1 and §2.3. §2.4 is done except for the comparison ‖f‖_{M_ψ} ≤ C ‖f‖′.
  - Missing: transport of fully symmetric norms to σ-finite spaces (§2.2), and the distribution-function form of the weak Lᵖ quasi-norm with its 2^(1/p) quasi-triangle inequality (§2.5).
  - §2.6 has only the power-gauge and constant-gauge checks.
- **Layer 3 is partial.**
  - §3.1: the definition and its permanence under quotients and complements. The c₀-operator characterisation and the separable reduction are missing.
  - §3.2: the reflexive check is done; the check that c₀ is not Grothendieck is missing.
  - §3.3: only the positive–negative decomposition.
  - §3.6: only the sub-2 sufficient condition.
  - Order-unit spaces and state spaces exist, but not AL/AM duality or Kakutani representation (§3.5).
  - Not found: order continuity (§3.4), §§3.7–3.8, Kühn's theorem and Lotz's theorem.
- **Layer 4 is partial.**
  - §4.1 has the comparison but not the induced lattice automorphism of M_ψ.
  - §4.2 has only its disjoint-transport majorant step.
  - Nothing from the Grothendieck conclusions of §4.2 onward has been found.

## The frontier

- **The disjoint-sum estimate in M_ψ (§4.2).** Under a uniform gap, show ‖u + v‖_{M_ψ} ≤ (2/c₂) max(‖u‖, ‖v‖) for disjoint u and v. With the sub-2 criterion, this gives weak nullity of bounded disjoint sequences in M_ψ. The truncation formula and gap constants it needs are in place.
- **The Marcinkiewicz norm comparison (§2.4).** Integrate f*(u) ≤ ‖f‖′ ψ(u)/u against the gauge-integral bound. Both ingredients are present.
- **The dual Banach lattice and order continuity (§§3.3–3.4, 3.6).** What remains is the lattice operations and Dedekind completeness of the dual, its solid norm, and the equivalence between order continuity of the dual norm and weak nullity of bounded disjoint sequences. Kühn's theorem and the necessity direction depend on these.
- **The rest of §3.1.** This is the characterisation through operators into c₀, together with the separable reduction. The supplier result [`exists_isWeaklyCompact_apply_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/WeaklyCompact/ZeroAtInfty.html#TauCeti.exists_isWeaklyCompact_apply_eq) and [Gantmacher's theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/WeaklyCompact/Basic.html#ContinuousLinearMap.isWeaklyCompact_precomp_iff) are both present.
- **Transport of fully symmetric norms (§2.2) and sets of prescribed measure (§1.4).** These are f ↦ ρ(f*) on σ-finite spaces of mass γ, and the Sierpiński-based supremum formula; §§4.9–4.11 need them.
