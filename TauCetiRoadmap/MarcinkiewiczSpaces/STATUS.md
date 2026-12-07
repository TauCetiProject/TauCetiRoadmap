<!--tauceti-status:v1 {"roadmap":"MarcinkiewiczSpaces","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"equimeasurability and the truncation formula are unconfirmed here; the supremum over sets of prescribed measure (§1.4) and the checks","state":"partial"},{"id":"Layer 2","remaining":"full symmetry, the Marcinkiewicz norm, dilation-gap lemmas, weak L^p and the checks (§§2.2–2.6)","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"}],"readme_sha":"98ce364bc875e8b1f402eb0d27ddf0d8e34bc0ae4585025f59e9a8195c404533","roadmap":"MarcinkiewiczSpaces","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: MarcinkiewiczSpaces

This file documents the status of the MarcinkiewiczSpaces roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The groundwork for the first two layers is in place: rearrangements now obey subadditivity and monotone convergence, and general Banach function spaces exist, with completeness under the Fatou property. The Marcinkiewicz and weak L^p spaces themselves have not appeared, and this report has no evidence on the Grothendieck-space and endpoint layers.

### Named results

- **The Riesz–Fischer theorem for function norms** — the space cut out by a function norm with the Fatou property is complete, so it is a Banach lattice ([`completeSpace_space`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm.completeSpace_space)).
- **Subadditivity of the integrated rearrangement** — ∫₀ᵗ (f + g)* ≤ ∫₀ᵗ f* + ∫₀ᵗ g*, the triangle inequality for the K-functional of (L¹, L∞) and the key to the Marcinkiewicz norm's triangle inequality ([`lintegral_decreasingRearrangement_add_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/DecreasingRearrangement.html#MeasureTheory.Measure.lintegral_decreasingRearrangement_add_le)).
- **Monotone convergence for rearrangements** — if fₙ increases almost everywhere to g then fₙ* increases to g*, and so do their integrals against any measure on ℝ ([`tendsto_decreasingRearrangement_of_monotone`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/DecreasingRearrangement.html#MeasureTheory.Measure.tendsto_decreasingRearrangement_of_monotone), [`tendsto_lintegral_decreasingRearrangement_of_monotone`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/DecreasingRearrangement.html#MeasureTheory.Measure.tendsto_lintegral_decreasingRearrangement_of_monotone)).
- **Countable interpolation in function spaces** — any countable family lying below another countable family is separated by an element of the space, which is the hypothesis Kühn's and Lotz's theorems require ([`exists_between_of_forall_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm.exists_between_of_forall_le)).

### Notable definitions and infrastructure

- **Function norms** ([`FunctionNorm`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm)) act on almost-everywhere classes of extended nonnegative functions. Each one determines a [space](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm.space) of real classes, which carries the normed-lattice structure, ordered-module structure and solid norm that the roadmap's Banach-lattice conventions ask for. The Marcinkiewicz space is meant to arise as one instance.
- **The Fatou property** ([`HasFatouProperty`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm.HasFatouProperty)) gives completeness and countable subadditivity. The Lebesgue integral is the [first instance](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/FunctionNorm.html#TauCeti.FunctionNorm.hasFatouProperty_lintegral).

### Roadmap coverage

Layer 1 is partial. The decreasing rearrangement itself was already in place before the work recorded here. Monotone convergence (§1.1) and subadditivity of the integrated rearrangement (§1.3) are now proved. This report does not establish the rest of §§1.1–1.3, including equimeasurability and the truncation formula. The supremum over sets of prescribed measure (§1.4) and the checks (§1.5) have not been seen. Layer 2 is partial: §2.1 is done, with the function norm, Fatou property, solid normed lattice, a.e. finiteness, completeness and countable interpolation. Full symmetry, the Marcinkiewicz norm, the dilation-gap lemmas, weak L^p and the checks (§§2.2–2.6) have not been seen. The supplied material does not let this report assess Layers 3 and 4, the Grothendieck property, the Banach-lattice dual, Kühn's and Lotz's theorems, and the endpoint criteria.

## The frontier

- **The Marcinkiewicz norm (§§2.2–2.3).** Define full symmetry, then show that sup_t ψ(t)⁻¹ ∫₀ᵗ f* is a fully symmetric function norm with the Fatou property. Subadditivity and monotone convergence of the integrated rearrangement supply the triangle inequality and the Fatou property, and the Riesz–Fischer theorem then makes M_ψ a Banach lattice.
- **Dilation gaps and the gauge integral (§2.4).** This is concave real analysis on ψ, independent of the measure theory. It includes the equivalence of the uniform gap with the two endpoint gaps and the bound on ∫₀ᵗ ψ(u)/u du, and the comparison with sup_t t f*(t)/ψ(t) follows from it.
- **Weak L^p (§2.5).** The quasi-norm, its distribution-function form, and the equivalence with M_ψ for ψ(t) = t^(1−1/p), once §§2.3–2.4 are in.
- **Supremum over sets of prescribed measure (§1.4).** This needs Sierpiński's theorem from SchattenClassesAndSchurMultipliers to split level sets on atomless spaces.
- **The Grothendieck property (§3.1).** The definition and its operator characterisation through weakly compact maps into C₀(ℕ). It depends on the Eberlein–Šmulian and Gantmacher material in BanachSpaceTheory, and its status is not established here.
