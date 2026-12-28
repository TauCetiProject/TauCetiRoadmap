# Progress log: RenewalTheoryInInfiniteMean

An append-only record of what landed on the RenewalTheoryInInfiniteMean roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"6ba1c8ce665bf9bd9f695c503ed1ec8a0aa5ddba","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#20504"],"roadmap":"RenewalTheoryInInfiniteMean","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
## RenewalTheoryInInfiniteMean: 2026-12-25 to 2026-12-25 (`6ba1c8c` to `f4d86a5`)

The roadmap's first target is proved: the [Abelian estimate](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/TailFunction.html#TauCeti.tendsto_one_sub_laplaceTransform_div_tailFn) says that if the tail of a probability law `F` on `ℝ≥0` is regularly varying with index `−α`, `α < 1`, then `(1 − F̂(s))/F̄(1/s) → Γ(1 − α)` as `s ↓ 0` (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/20504). It follows the roadmap's route through a general [Abelian theorem for Laplace integrals of regularly varying functions](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/RegularVariation/Laplace.html#TauCeti.IsRegularlyVarying.tendsto_integral_mul_exp_neg_div_div_mul), `∫₀^∞ U(v) e^(−v/x) dv ∼ Γ(ρ + 1) x U(x)` for index `ρ > −1`, and the identity [writing the Laplace transform through the tail](https://taucetiproject.org/docs/TauCeti/Analysis/CompletelyMonotone/Laplace/TailFunction.html#TauCeti.laplaceTransform_eq_sub_mul_integral_tailFn), `μ̂(t) = μ(ℝ≥0) − t ∫₀^∞ μ((v, ∞)) e^(−tv) dv`.

Along the way the roadmap's one new definition landed: the [tail function](https://taucetiproject.org/docs/TauCeti/Analysis/CompletelyMonotone/Laplace/TailFunction.html#TauCeti.tailFn) `x ↦ F((x, ∞))` on the whole real line. It comes with the basic facts the later layers will lean on: it is nonincreasing, right-continuous, measurable and locally integrable, it tends to zero, and it complements the mass function to the total mass. Nothing yet touches the stable limit of the sums, the integrated renewal theorem, or anything beyond the first layer.
