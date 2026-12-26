<!--tauceti-status:v1 {"roadmap":"RenewalTheoryInInfiniteMean","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the stable limit of Sₙ/aₙ with a quantile norming (§1.2) and the integrated renewal theorem (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"the Dynkin–Lamperti theorem (§2.2) and the generalized arcsine law (§2.3), after §1.3","state":"untouched"},{"id":"Layer 3","remaining":"the local large deviation bound (§3.1) and the negligibility of small indices for α \u003e 1/2 (§3.2)","state":"untouched"},{"id":"Layer 4","remaining":"the lattice and nonlattice strong renewal theorems (§§4.1, 4.2) and the local arcsine law (§4.3)","state":"untouched"}],"readme_sha":"52bf81498924a7d9ff6a2725e30e977f3e1317e5f68fe98471ca75373ed714c2","roadmap":"RenewalTheoryInInfiniteMean","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: RenewalTheoryInInfiniteMean

This file documents the status of the RenewalTheoryInInfiniteMean roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening step is done. The Abelian estimate for the Laplace transform of a regularly varying tail (§1.1) is proved, so Layer 1 is partial. The stable limit of the sums, the integrated renewal theorem, the Dynkin–Lamperti theorem, the local bounds and the strong renewal theorems have not begun.

### Named results

- **The Abelian estimate** — if the tail `F̄` of a probability law on `ℝ≥0` is regularly varying with index `−α`, `α < 1`, then `(1 − F̂(s))/F̄(1/s) → Γ(1 − α)` as `s ↓ 0`; this is the input to both the stable limit and the integrated renewal theorem ([`TauCeti.tendsto_one_sub_laplaceTransform_div_tailFn`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/TailFunction.html#TauCeti.tendsto_one_sub_laplaceTransform_div_tailFn)).
- **The Abelian theorem for Laplace integrals** — for a measurable `U`, regularly varying with index `ρ > −1` and integrable near `0`, `∫₀^∞ U(v) e^(−v/x) dv ∼ Γ(ρ + 1) x U(x)` as `x → ∞`; it is the general form from which the estimate above follows ([`TauCeti.IsRegularlyVarying.tendsto_integral_mul_exp_neg_div_div_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/Laplace.html#TauCeti.IsRegularlyVarying.tendsto_integral_mul_exp_neg_div_div_mul)).

### Notable definitions and infrastructure

- **The tail function** `x ↦ F((x, ∞))` of a measure on `ℝ≥0`, as a function on the real line. It is the object every theorem of the roadmap is stated in. It is proved nonincreasing, right-continuous, measurable and locally integrable, which is what lets the regular-variation machinery apply to it ([`TauCeti.tailFn`](https://taucetiproject.org/docs/TauCeti/Analysis/CompletelyMonotone/Laplace/TailFunction.html#TauCeti.tailFn)).
- **The Laplace transform through the tail**, `μ̂(t) = μ(ℝ≥0) − t ∫₀^∞ μ((v, ∞)) e^(−tv) dv` for a finite measure. It turns `1 − F̂(s)` into a Laplace integral of `F̄` ([`TauCeti.laplaceTransform_eq_sub_mul_integral_tailFn`](https://taucetiproject.org/docs/TauCeti/Analysis/CompletelyMonotone/Laplace/TailFunction.html#TauCeti.laplaceTransform_eq_sub_mul_integral_tailFn)).

### Roadmap coverage

Layer 1 is partial: §1.1 is done, while the stable limit of `Sₙ/aₙ` with a quantile norming (§1.2) and the integrated renewal theorem (§1.3) are not in the tree. Layers 2, 3 and 4 are untouched. The tree has no Dynkin–Lamperti theorem or generalized arcsine law for the last renewal, no local large deviation bound or small-index estimate, and no strong renewal theorem, lattice or nonlattice, nor the local arcsine law. The decomposition at the last renewal (§2.1) is not a target, and it is not in the tree either.

## The frontier

- **The stable limit of the sums (§1.2).** What remains is the existence of a quantile norming, convergence of the transforms `F̂(λ/aₙ)ⁿ → exp(−Γ(1 − α) λ^α)`, and identifying the limit as a one-sided stable law. The tools are in the tree: the [continuity theorem for Laplace transforms](https://taucetiproject.org/docs/TauCeti/Analysis/CompletelyMonotone/Laplace/Continuity.html#TauCeti.tendsto_massFunction_of_tendsto_laplaceTransform), the [stable laws](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Stable/Basic.html#TauCeti.Probability.stableMeasure) and [uniqueness of Laplace transforms](https://taucetiproject.org/docs/TauCeti/Analysis/CompletelyMonotone/Laplace/Representation.html#TauCeti.Measure.ext_of_forall_laplaceTransform_natCast_eq).
- **The integrated renewal theorem (§1.3).** `U([0, x]) F̄(x) → 1/(Γ(1 + α) Γ(1 − α))` remains. Its route needs the Tauberian direction of Karamata's theorem for Laplace transforms (InfinitelyDivisibleLawsAndTriangularArrays §6.4). A search of the tree finds only the Abelian direction, so that supplier theorem appears to be the blocker.
- **The Dynkin–Lamperti theorem and the generalized arcsine law (§§2.2, 2.3).** Both are unstarted. They wait on §1.3, plus the decomposition at the last renewal (§2.1), which comes from Tau Ceti's [excess-tail identity](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/Excess/Basic.html#TauCeti.Probability.measureReal_lt_renewalExcess) as in `Suggested.lean`.
- **The local large deviation bound (§3.1).** This is unstarted. Potter's bound is available ([`TauCeti.IsRegularlyVarying.potter_bound`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/Potter.html#TauCeti.IsRegularlyVarying.potter_bound)). The uniform local bound in a stable domain (StableLocalLimitTheorems §4.1) does not appear in the tree, and §1.2 is needed too.
- **The strong renewal theorems and the local arcsine law (Layer 4).** These are unstarted. They need §3.2 and the lattice and nonlattice local limit theorems in stable domains (StableLocalLimitTheorems §§2.1, 3.1), and a search of the tree finds neither.
