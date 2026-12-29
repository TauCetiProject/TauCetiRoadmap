# Roadmap: evidence lower bounds

**Summary.** In a latent-variable model the probability of an observation, its evidence, is an
integral over the latent space that can rarely be computed. Variational inference replaces
the logarithm of the evidence by lower bounds that are expectations under a chosen proposal law
`q`, and fits `q` or the model by maximizing them. This roadmap proves the main theorems about
these bounds. For a fixed observation the model is a finite measure `p` on the latent space; its
total mass `p(Z)` is the evidence and `p / p(Z)` is the posterior. The importance weight is the
density `w = dp/dq`. Statements about the bounds assume that `q` is a probability measure with
`q ≪ p` and that `log w` is `q`-integrable; some also need `p ≪ q`.

Its headline theorems:

- *Importance-weighted bounds.* Let `L_k` be the expected logarithm of the average of `w` over `k`
  independent samples of `q`. For `k ≥ 1` the bounds increase with `k` and stay below
  `log p(Z)`, and one of them equals `log p(Z)` exactly when `q` is the posterior. If also
  `p ≪ q`, they converge to `log p(Z)`, and they increase strictly unless `q` is the posterior.
- *The augmented view.* Draw `n + 1` samples of `q`, select one with probability proportional to
  its weight, and put it first. When `p ≪ q`, the relative entropy of the law of the result from
  the posterior times `n` copies of `q` is exactly `log p(Z) − L_(n+1)`. Hence the selected sample
  converges in law to the posterior in relative entropy, and for `|t| ≤ C` the bias of the
  self-normalized importance sampling estimate of the posterior mean of `t` is at most
  `C √(2 (log p(Z) − L_(n+1)))`.
- *Greedy training of deep belief networks.* For a restricted Boltzmann machine and a law of data,
  replacing the hidden law by the visible law of a second machine that fits the aggregated
  posterior of the hidden units at least as well as the transposed machine does not decrease the
  average log-likelihood of the data.
- *The free-energy view of EM.* On a finite space of missing values with positive complete-data
  densities, the pairs that maximize the evidence lower bound jointly over laws of the missing
  values and parameters are exactly the pairs formed by a maximizer of the observed-data
  likelihood and its conditional law of the missing values.

The roadmap builds on Tau Ceti's importance weights, restricted Boltzmann machines (the layers
of a deep belief network) and EM objects, on the self-normalized estimate of
ImportanceSamplingAndVarianceReduction, and on Mathlib's posterior kernel and relative entropy.

Layer 1 below fixes the weights, identifies Mathlib's posterior with the normalized joint measure,
defines the bounds and proves the evidence lower bound identity. Layer 2 proves the theorems on
the importance-weighted bounds. Layer 3, which uses Layers 1 and 2, treats the augmented proposal.
Layer 4 proves the greedy bound for deep belief networks and uses no other layer; Layer 5 treats
the free-energy view of EM and uses only the evidence lower bound and its identity from Layer 1.

## Conventions

- **Model and posterior.** `Z` is a measurable space. For a fixed observation the model is a
  finite measure `p` on `Z`: in the usual setting `p(dz) = p(x, z) dz`, the joint density at the
  observation `x` against a reference measure. The evidence is `p(Z)`, written `p.real Set.univ`
  in the statements, and the posterior is `(p Set.univ)⁻¹ • p`. 1.2 shows that this is Mathlib's
  posterior kernel at almost every observation when the likelihood has a density.
- **Proposal and weight.** The proposal `q` is a probability measure on `Z`, and the weight is
  `isWeight p q z = (p.rnDeriv q z).toReal`, Tau Ceti's `TauCeti.isWeight`. When `p ≪ q` it
  is a density of `p` with respect to `q`; in general it is the density of the part of `p`
  absolutely continuous with respect to `q`. For finite `p`, the hypothesis `q ≪ p` says that the
  weight is positive `q`-almost everywhere.
- **Samples.** Independent samples of law `q` are the coordinates `ω i` of
  `Measure.infinitePi fun _ : ℕ ↦ q` on `ℕ → Z`; the bound `L_k` uses the first `k` of them.
- **Junk values.** `Real.log 0 = 0`, the Bochner integral of a non-integrable function is `0`,
  and the average of no samples is `0`. So every statement about `L_k` assumes `k ≥ 1`, positivity
  of the weight (`q ≪ p`) and integrability of `log w` under `q`; Checks of 1.3 and 2.1 show that
  each of these is needed. Relative entropy is Mathlib's `InformationTheory.klDiv`, with values in
  `[0, ∞]`.
- **Machines.** Restricted Boltzmann machines are Tau Ceti's (namespace
  `TauCeti.RestrictedBoltzmannMachine`): visible configurations `ι → Bool`, hidden configurations
  `κ → Bool` for finite `ι` and `κ`, parameters `θ : Params ι κ`, the joint law the Gibbs measure
  of the energy, with its marginals and its two conditional kernels. The average log-likelihood
  of a data law `q` under a law `r` on the visible configurations is
  `∫ v, Real.log (r.real {v}) ∂q`.
- **EM objects.** The observed-data likelihood, its logarithm and the conditional law of the
  missing part are Tau Ceti's `MeasureTheory.Measure.obsLikelihood`,
  `MeasureTheory.Measure.obsLogLikelihood` and `MeasureTheory.Measure.missingLaw`, for a
  complete-data density `f : E → Z → ℝ` integrated against `ρ`.

## Layer 1: importance weights, the posterior and the two bounds

### 1.1 Importance weights and estimates

The weight and the importance sampling average are Tau Ceti's `TauCeti.isWeight` (the weight
`dp/dq` read in `ℝ`) and `TauCeti.isEstimator` (the average `(1/n) Σ_{i<n} f(X i ω) w(X i ω)`,
`0` for `n = 0`). The self-normalized average is introduced in 3.4, where it is first used.

- The importance sampling average of `f = 1` is the average of the weights.

*Needs:* Tau Ceti `TauCeti.isWeight`, `TauCeti.isEstimator`.

### 1.2 Bayes' formula with a likelihood density

Let `Z` be standard Borel and nonempty, `μ` a finite measure on `Z` (the prior), `κ` a finite
kernel from `Z` to a measurable space `X` (the likelihood), `ν` a σ-finite measure on `X`, and
`ℓ : Z → X → ℝ≥0∞` jointly measurable with `κ z = ν.withDensity (ℓ z)` for every `z`. Prove
(`posterior_ae_eq_smul_withDensity`) that for `(κ ∘ₘ μ)`-almost every `x` the joint measure
`μ.withDensity (ℓ · x)` has positive finite mass and Mathlib's posterior is

    (κ†μ) x = ((μ.withDensity (ℓ · x)) Set.univ)⁻¹ • μ.withDensity (ℓ · x).

So for almost every observation the posterior of the conventions, built from the joint measure
`p = μ.withDensity (ℓ · x)`, is Mathlib's posterior, and its evidence `p(Z) = ∫ ℓ z x dμ(z)` is
the density of `κ ∘ₘ μ` with respect to `ν` at `x`.

Route (proved here): write `m(x) = ∫⁻ ℓ z x dμ(z)`. By Tonelli (`lintegral_lintegral_swap`),
`κ ∘ₘ μ = ν.withDensity m`; as `κ ∘ₘ μ` is finite, `m < ∞` `ν`-almost everywhere, and
`m > 0` `(κ ∘ₘ μ)`-almost everywhere because the set `{m = 0}` has `(κ ∘ₘ μ)`-measure
`∫_{m = 0} m dν = 0`. Let `η x = m(x)⁻¹ • μ.withDensity (ℓ · x)`, a kernel of total mass at most
`1` (it is `0` where `m(x)` is `0` or `∞`). On a rectangle `A × B`, Tonelli gives
`((κ ∘ₘ μ) ⊗ₘ η)(A × B) = ∫_A ∫_B ℓ z x dμ(z) dν(x) = (μ ⊗ₘ κ)(B × A)`, so
`(κ ∘ₘ μ) ⊗ₘ η` is the image of `μ ⊗ₘ κ` under the swap, and Mathlib's
`ae_eq_posterior_of_compProd_eq` gives `η = κ†μ` almost everywhere. No countability of `X` is
used. Mathlib's own Bayes formula `ProbabilityTheory.posterior_eq_withDensity` writes `(κ†μ) x` as
`μ` with the density `z ↦ κ.rnDeriv (Kernel.const _ (κ ∘ₘ μ)) z x`; it assumes that
`κ z ≪ κ ∘ₘ μ` for `μ`-almost every `z` and that `Z` is countable or the σ-algebra of `X`
countably generated, and it does not identify that density
with `ℓ z x` divided by the evidence `m(x)`, which is the content of 1.2.

**Checks.**

- Prior uniform on `Z = {0, 1}`, `X = {0, 1}` with counting measure, `ℓ z 1 = 1/4, 3/4` for
  `z = 0, 1`: at `x = 1` the joint measure is `(1/8, 3/8)`, the evidence `1/2` and the posterior
  `(1/4, 3/4)`.
- The statement is almost everywhere and cannot hold at every `x`: at an `x` with
  `ℓ z x = 0` for all `z` the joint measure is `0`, while `(κ†μ) x` is a probability measure.

*Needs:* Mathlib `ProbabilityTheory.posterior`, `ProbabilityTheory.ae_eq_posterior_of_compProd_eq`,
`MeasureTheory.lintegral_lintegral_swap`, `Measure.compProd`, `Measure.withDensity`.

### 1.3 The evidence lower bound and the importance-weighted bounds

Define `elbo p r = ∫ z, Real.log (isWeight p r z) ∂r`, the evidence lower bound of a probability
measure `r` (Kingma–Welling, eqs. (1)–(2), p. 3), and

    iwElbo p q k = ∫ ω, Real.log (isEstimator p q (fun _ ↦ 1) (fun i ω ↦ ω i) k ω)
                     ∂(Measure.infinitePi fun _ : ℕ ↦ q),

the importance-weighted bound `L_k = E log ((1/k) Σ_{i<k} w(z_i))` with `z_i` independent of law
`q` (Burda–Grosse–Salakhutdinov, eq. (8), p. 3). Then `iwElbo p q 1 = elbo p q`, since the first
coordinate has law `q`.

**Checks.**

- `Z = {0, 1}`, `q` uniform, `p = (1/4, 3/4)`: the weights are `1/2` and `3/2`, `p(Z) = 1`, and
  `L_1 = (1/2) log(3/4)`; the average of two weights takes the values `1/2, 1, 3/2` with
  probabilities `1/4, 1/2, 1/4`, so `L_2 = (1/4) log(3/4)`. In general here
  `L_k = Σ_j C(k, j) 2^(−k) log((k + 2j)/(2k))`.
- `k = 0`: the average of no samples is `0`, so `iwElbo p q 0 = Real.log 0 = 0`; with `w = 1/2`
  (`p = q/2`) this exceeds `L_1 = log(1/2)`.
- `q = p` with `p` a probability measure: `w = 1`, and `L_k = 0 = log p(Z)` for every `k ≥ 1`.

*Needs:* 1.1; Mathlib `Measure.infinitePi`, `measurePreserving_eval_infinitePi`.

### 1.4 The evidence lower bound identity

Let `p` be a finite measure on `Z` and `r` a probability measure with `r ≪ p` and
`log (dp/dr)` `r`-integrable. Prove (`elbo_add_toReal_klDiv_eq_log`) that `KL(r ‖ posterior)` is
finite, that

    elbo p r + KL(r ‖ posterior) = log p(Z),

and that `elbo p r = log p(Z)` exactly when `r` is the posterior `(p Set.univ)⁻¹ • p`
(Kingma–Welling, eq. (1), p. 3). No proposal `q` enters, and `r` may vanish where `p` does not.

Route (proved here): `p ≠ 0` because `r ≪ p` and `r ≠ 0`, so `c = p(Z)⁻¹` is positive and
finite. By definition `log (isWeight p r)` is `llr p r`, and `−llr r p = llr p r` `r`-almost
everywhere (`MeasureTheory.neg_llr`, as `r ≪ p`); so `llr r p` is `r`-integrable and
`elbo p r = −∫ llr r p dr`. By `MeasureTheory.llr_smul_right`,
`llr r (c • p) = llr r p + log p(Z)` `r`-almost everywhere, so `llr r (c • p)` is integrable,
`KL(r ‖ c • p)` is finite (`InformationTheory.klDiv_ne_top`), and, both measures being
probability measures, `InformationTheory.toReal_klDiv_of_measure_eq` gives
`KL(r ‖ c • p) = −elbo p r + log p(Z)`. The equality case is
`InformationTheory.klDiv_eq_zero_iff`, the divergence being finite.

**Checks.**

- Running example of 1.3 with `r = q`:
  `elbo p q = (1/2) log(1/2) + (1/2) log(3/2) = (1/2) log(3/4)` and
  `KL(q ‖ posterior) = (1/2) log 2 + (1/2) log(2/3) = (1/2) log(4/3)`; the sum is `0 = log p(Z)`.
- A proposal with a zero cell: `r = δ₁` and `p = (1/4, 3/4)` give `elbo p r = log(3/4)` and
  `KL(r ‖ posterior) = log(4/3)`, with sum `0`.
- `r ≪ p` is needed: `p = δ₀` and `r = δ₁` on `{0, 1}` give `dp/dr = 0` `r`-almost everywhere,
  so in Lean `elbo p r = Real.log 0 = 0 = log p(Z)`, although `r` is not the posterior `δ₀` and
  `KL(r ‖ posterior) = ∞`.

*Needs:* 1.3; Mathlib `MeasureTheory.neg_llr`, `MeasureTheory.llr_smul_right`,
`InformationTheory.klDiv_ne_top`, `InformationTheory.toReal_klDiv_of_measure_eq`,
`InformationTheory.klDiv_eq_zero_iff`.

### Examples

- The running example: `Z = {0, 1}`, `q` uniform, `p = (1/4, 3/4)`, evidence `1`, posterior
  `(1/4, 3/4)`, weights `(1/2, 3/2)`.

### Dependencies

- §1.1 uses Tau Ceti's importance weights only; §§1.2–1.4 use Mathlib's posterior kernel,
  infinite product measures and relative entropy, and §1.4 uses §1.3.

## Layer 2: the importance-weighted bounds

### 2.1 Monotonicity and the upper bound

Let `p` be finite and `q` a probability measure with `q ≪ p` and `log w` `q`-integrable. Prove
(`iwElbo_monotoneOn_and_le_log`) that `k ↦ L_k` is monotone on `k ≥ 1` and that
`L_k ≤ log p(Z)` for every `k ≥ 1` (Burda–Grosse–Salakhutdinov, Theorem 1, eq. (10), p. 4, proof
in Appendix A, parts 1 and 2, p. 10). The statement does not assume `p ≪ q`.

Route:

1. *Integrability.* `q ≪ p` makes `w > 0` `q`-almost everywhere, so the average `M_k` of the
   first `k ≥ 1` weights is positive almost surely. By concavity of `log`,
   `(1/k) Σ_{i<k} log w(ω i) ≤ log M_k ≤ M_k − 1`, and both bounds are integrable (the first by
   the integrability of `log w`, the second because `∫ w dq ≤ p(Z)`), so `log M_k` is integrable
   and `L_k` is not a junk value.
2. *Upper bound.* By Tau Ceti's identity `∫ f w dq = ∫ f dp − ∫ f d(p.singularPart q)`
   (`TauCeti.integral_mul_isWeight`) with `f = 1`, and by
   linearity, `c = E M_k = ∫ w dq ≤ p(Z)`, and `c > 0` as `w > 0` `q`-almost everywhere. The
   tangent line of `log` at `c` (`Real.log_le_sub_one_of_pos` at `M_k / c`) gives
   `log M_k ≤ log c + M_k / c − 1` almost surely, and integrating gives
   `L_k ≤ log c ≤ log p(Z)`. (Mathlib's integral Jensen inequality `ConcaveOn.le_map_integral`
   needs a closed convex set on which the function is concave and continuous; `log` is concave
   only on the open half-line, so it does not apply directly.)
3. *Monotonicity.* For `1 ≤ m ≤ k`, `M_k` is the average over the `m`-element subsets `I` of the
   first `k` indices of the averages `M_I` over `I`. On the event, of probability `1` by step 1,
   where the first `k` weights are positive, concavity of `log` on the positive half-line gives
   `log M_k ≥` the average of `log M_I`. Each `M_I` has the law of `M_m` because the coordinates
   are independent with law `q` (`iIndepFun_infinitePi`). Taking expectations gives `L_k ≥ L_m`.

**Checks.**

- Running example: `L_1 = (1/2) log(3/4) < L_2 = (1/4) log(3/4) < L_3 < L_4 < 0 = log p(Z)`,
  computed exactly from the closed form of 1.3.
- `q ≪ p` is needed: `q` uniform on `{0, 1}`, `p = δ₁`, so `w = (0, 2)`. In Lean,
  `L_1 = (1/2) Real.log 0 + (1/2) log 2 = (1/2) log 2 > 0 = log p(Z)`, and
  `L_2 = (1/4) log 2 < L_1`. (Without the junk value both are `−∞`.)
- Integrability of `log w` is needed: `Z = ℕ`, `q{n} = 2^(−(n+1))`, `w(n) = exp(−4^n)`, so
  `p(ℕ) = Σ 2^(−(n+1)) exp(−4^n) ≤ e^(−1) < 1` and `∫ log w dq = −Σ 2^(n−1) = −∞`; the Bochner
  integral `L_1` is then `0 > log p(ℕ)`.
- `p ≪ q` is not assumed: `q = δ₀` on `{0, 1}` and `p = δ₀ + δ₁` give `w(0) = 1`, `L_k = 0` for all
  `k ≥ 1` and `log p(Z) = log 2`.

*Needs:* 1.1, 1.3; Tau Ceti `TauCeti.integral_mul_isWeight`; Mathlib
`ConcaveOn.le_map_sum` (finite Jensen) with `strictConcaveOn_log_Ioi`,
`Real.log_le_sub_one_of_pos`, `iIndepFun_infinitePi`, `measurePreserving_eval_infinitePi`,
`Measure.rnDeriv_pos'`.

### 2.2 Convergence to the log-evidence

Let `p` be finite and `q` a probability measure with `p ≪ q`, `q ≪ p` and `log w` `q`-integrable.
Prove (`tendsto_iwElbo`) that `L_k → log p(Z)` as `k → ∞`.

Burda–Grosse–Salakhutdinov, Theorem 1, p. 4 (part 3 of Appendix A, p. 10), assume instead that
`w` is bounded. As printed that is false: for `q` uniform on `{0, 1}` and `w = (0, 2)` (bounded),
every `M_k` vanishes with probability `2^(−k) > 0`, so `L_k = −∞` for every `k` while
`log p(Z) = 0`. So positivity of the weight is necessary, but positivity and boundedness together
are still not sufficient: let `T ≥ e` have `P(T > t) = 1/log t` for `t ≥ e` under `q` and
`w = exp(−T)`, so that `0 < w ≤ 1`, `p ≪ q` and `q ≪ p`; then `log M_k ≤ −min_{i<k} T_i` and
`E min_{i<k} T_i = e + ∫_e^∞ (log t)^(−k) dt = ∞`, so `L_k = −∞` for every `k` while
`0 < p(Z) ≤ 1`. Some integrability of `log w` is needed, and the hypotheses stated above are what
is proved sufficient. Boundedness neither implies nor follows
from the integrability of `log w` (a bounded weight can have `∫ log w dq = −∞`, and
`q{n} = 2^(−(n+1))`, `w(n) = (3/2)^n / 2` on `ℕ` is unbounded with `log w` integrable), so the
statement here is not a special case of theirs. Their printed argument also passes from almost
sure convergence of `M_k` to convergence of `E log M_k` without a domination step; the route
below supplies the lower half by Fatou's lemma.

Route (proved here):

1. *Strong law.* `w` and `log w` are `q`-integrable (`∫ w dq = p(Z)` as `p ≪ q`), so by
   `strong_law_ae` applied to `w(ω i)` and to `log w(ω i)`, `M_k → p(Z)` and
   `A_k = (1/k) Σ_{i<k} log w(ω i) → ∫ log w dq` almost surely; `p(Z) > 0` because `q ≪ p`, so
   `log M_k → log p(Z)` almost surely.
2. *Lower bound.* `D_k = log M_k − A_k ≥ 0` by concavity (step 1 of 2.1),
   `D_k → log p(Z) − ∫ log w dq` almost surely, and `E A_k = ∫ log w dq`. Fatou's lemma
   (`lintegral_liminf_le`) gives `liminf E D_k ≥ log p(Z) − ∫ log w dq`,
   that is `liminf L_k ≥ log p(Z)`.
3. *Upper bound.* `L_k ≤ log p(Z)` by 2.1.

**Checks.**

- Running example: `L_1, …, L_4` increase to `0 = log p(Z)` (2.1).
- `p ≪ q` is needed: with `q = δ₀` and `p = δ₀ + δ₁` on `{0, 1}`, `L_k = 0` for every `k`, while
  `log p(Z) = log 2`; the limit is the logarithm of the mass of the part of `p` that `q` sees.

*Needs:* 2.1; Mathlib `strong_law_ae`, `iIndepFun_infinitePi`,
`measurePreserving_eval_infinitePi`, `lintegral_liminf_le`.

### 2.3 Equality and strict increase

Let `p` be finite and `q` a probability measure with `q ≪ p` and `log w` `q`-integrable (the
hypotheses of 2.1). Prove (`iwElbo_eq_log_iff_and_strictMonoOn`):

- for every `k ≥ 1`, `L_k = log p(Z)` if and only if `q` is the posterior `(p Set.univ)⁻¹ • p`;
- if moreover `p ≪ q` and `q` is not the posterior, `k ↦ L_k` is strictly increasing on `k ≥ 1`.

The equivalence does not assume `p ≪ q`: it is implied by either side.

Route (proved here):

1. *Weight and posterior.* If `q = p / p(Z)` then `p(Z) > 0` (as `q ≪ p` and `q ≠ 0`),
   `p = p(Z) q`, so `p ≪ q` and `w = p(Z)` `q`-almost everywhere. If `p ≪ q` and `w = c`
   `q`-almost everywhere, then `p = q.withDensity (dp/dq) = c q`
   (`Measure.withDensity_rnDeriv_eq`) and `c = p(Z)`, so `q` is the posterior. Without `p ≪ q` a
   constant weight does not make `q` the posterior (a Check below).
2. *Equality.* If `q` is the posterior, `M_k = p(Z)` almost surely by step 1, so
   `L_k = log p(Z)`. Conversely let `L_k = log p(Z)` and `c = E M_k`. Step 2 of 2.1 gives
   `L_k ≤ log c ≤ log p(Z)`, so both are equalities. From `c = p(Z)` and
   `c = ∫ w dq = p(Z) − (p.singularPart q)(Z)` (`TauCeti.integral_mul_isWeight`, `f = 1`), the
   singular part vanishes, so `p ≪ q` (`Measure.singularPart_eq_zero`). From `L_k = log c`, the
   function `g = log c + M_k / c − 1 − log M_k`, which is nonnegative almost surely by the tangent
   line of 2.1, has integral `0`, so `g = 0` almost surely
   (`integral_eq_zero_iff_of_nonneg_ae`); as `Real.log_lt_sub_one_of_pos` makes `g > 0` where
   `M_k ≠ c`, `M_k = c` almost surely. Since `k M_k = w(ω 0) + S` with `S` independent of
   `w(ω 0)` (`iIndepFun_infinitePi`), `w(ω 0)` is almost surely a function of `S`, hence
   independent of itself and almost surely constant. With `p ≪ q`, step 1 makes `q` the posterior.
3. *Strict increase.* For `1 ≤ m < k`, the inequality of step 3 of 2.1 is strict at every `ω`
   where the first `k` weights are positive and not all equal, by strict concavity of `log` on
   the positive half-line: if `w_a ≠ w_b`, an `m`-subset containing `a` but not `b` and the
   subset obtained by exchanging them have different averages. The weights are positive almost
   surely (step 1 of 2.1), so if `w` is not almost everywhere constant this event has positive
   probability, and `L_m < L_k`. When `p ≪ q` and `q` is not the posterior, `w` is not almost
   everywhere constant by step 1.

**Checks.**

- Running example: `q` is not the posterior and `L_1 < L_2 < L_3 < L_4`.
- `p = 3q`: the weight is constant `3`, `q` is the posterior and `L_k = log 3` for every `k ≥ 1`.
- Evidence other than `1`: `q = (1/4, 3/4)`, `p = (1/8, 3/8)`; `q` is the posterior, `w = 1/2`
  and `L_k = log(1/2) = log p(Z)` for every `k ≥ 1`.
- `p ≪ q` is needed for the strict increase, and for step 1, but not for the equivalence: with
  `q = δ₀` and `p = δ₀ + δ₁` on `{0, 1}` the weight is constant `1`, `q` is not the posterior
  `(1/2, 1/2)`, and `L_k = 0` for every `k ≥ 1`, so the bounds are constant; the equivalence
  holds, both of its sides being false (`0 < log 2`).
- Without `p ≪ q` the bounds can still increase strictly: on `{0, 1, 2}`, `q = (1/2, 1/2, 0)` and
  `p = (1/4, 3/4, 1)` give the bounds of the running example, `L_1 < L_2 < L_3 < L_4 < 0`, below
  `log p(Z) = log 2`.
- `q ≪ p` is needed for the equivalence: `q` uniform on `{0, 1}` and `p = 2 δ₁` give `w = (0, 4)`;
  in Lean `L_1 = (1/2) Real.log 0 + (1/2) log 4 = log 2` and
  `L_2 = (1/4) Real.log 0 + (1/2) log 2 + (1/4) log 4 = log 2`, both equal to `log p(Z)`, although
  `q` is not the posterior.

*Needs:* 2.1; Tau Ceti `TauCeti.integral_mul_isWeight`; Mathlib
`Real.log_lt_sub_one_of_pos`, `integral_eq_zero_iff_of_nonneg_ae`, `Measure.singularPart_eq_zero`,
`iIndepFun_infinitePi`, `Measure.withDensity_rnDeriv_eq`, `StrictConcaveOn.lt_map_sum` with
`strictConcaveOn_log_Ioi`.

### Examples

- Burda–Grosse–Salakhutdinov's case `k = 1`: `L_1 = elbo p q` is the evidence lower bound of `q`
  itself, so 2.1 says that averaging more weights never makes the bound worse.

### Dependencies

- §§2.1–2.3 use §§1.1 and 1.3; Tau Ceti's `TauCeti.integral_mul_isWeight`; Mathlib's strong
  law, finite Jensen inequality, tangent-line bounds for `log` and Fatou lemma.

## Layer 3: the augmented proposal

### 3.1 The law of the selected sample and the others

Define `iwJoint p q n`, a measure on `Z × (Fin n → Z)` (the selected sample and the `n` others):
the product `q ⊗ qⁿ` with density

    (z, z') ↦ w(z) / ((n + 1)⁻¹ (w(z) + Σ_i w(z' i))),

read as `0` where the denominator is `0`. Prove (`iwJoint_eq_bind`) that, for a probability
measure `q` and any `p`, `iwJoint p q n` is the law of the following selection: draw
`y : Fin (n + 1) → Z` from `qⁿ⁺¹`; if some weight `w(y j)` is positive, choose the index `m`
with probability `w(y m) / Σ_j w(y j)` and return `(y m, Fin.removeNth m y)`, the selected sample
followed by the others in their order; if all `n + 1` weights vanish, return nothing. So the law
is a subprobability measure, of mass the probability that some weight is positive (a probability
measure when `p` is finite and `q ≪ p`, 3.2). In Lean the right side is
`(Measure.pi fun _ ↦ q).bind fun y ↦ Σ_m ofReal (w(y m) / Σ_j w(y j)) • δ_(y m, Fin.removeNth m y)`
(Domke–Sheldon, Algorithm 1 and Theorem 1, eq. (6), pp. 3–4, proof in Appendix A.2, p. 14).

Route: both sides give a measurable rectangle the same mass. On the right, by `Measure.bind_apply`
and Tonelli, the mass is the sum over `m` of the integral over `y` of the selection probability.
The map `y ↦ (y m, Fin.removeNth m y)` sends `qⁿ⁺¹` to `q ⊗ qⁿ` (a permutation of coordinates of a
product measure), and the sum of the weights is invariant under it, so each of the `n + 1` terms
equals the integral of `w(z) / Σ` against `q ⊗ qⁿ`; their sum is the left side. Where all
weights vanish both sides give mass `0`.

**Checks.**

- Running example, `n = 1`: `iwJoint` gives `(0, 0), (0, 1), (1, 0), (1, 1)` the masses
  `1/4, 1/8, 3/8, 1/4`, and enumerating the selection gives the same four masses.
- `n = 0`: the density is `1` where `w > 0` and `0` where `w = 0`, so for finite `p` with `q ≪ p`
  (then `w > 0` `q`-almost everywhere) `iwJoint p q 0` is `q` times the point mass on the
  one-point space `Fin 0 → Z`. Finiteness of `p` matters: on a one-point `Z` with `q = δ` and
  `p = ∞ · δ`, `q ≪ p` but `w = ∞.toReal = 0`, and `iwJoint p q n = 0` for every `n`.

*Needs:* 1.1; Mathlib `Measure.bind`, `Measure.bind_apply`, `Measure.pi`, `Fin.removeNth`,
`Measure.withDensity`.

### 3.2 The gap is a relative entropy

Let `p` be finite and `q` a probability measure with `p ≪ q`, `q ≪ p` and `log w`
`q`-integrable. Prove (`isProbabilityMeasure_iwJoint_and_klDiv_eq`) that `iwJoint p q n` is a
probability measure and

    klDiv (iwJoint p q n) (posterior ⊗ qⁿ) = ENNReal.ofReal (log p(Z) − L_(n+1)),

with `posterior ⊗ qⁿ = ((p Set.univ)⁻¹ • p).prod (Measure.pi fun _ ↦ q)` (Domke–Sheldon,
Theorem 1, eq. (7), p. 3, proof p. 14). In particular the divergence is finite.

Route:

1. *Mass.* By the symmetry of 3.1, the mass of `iwJoint p q n` is the `qⁿ⁺¹`-probability that
   some weight is positive, which is `1` as `w > 0` `q`-almost everywhere.
2. *Density.* As `p ≪ q`, the posterior is `q` with density `w / p(Z)`, so
   `posterior ⊗ qⁿ` is `q ⊗ qⁿ` with density `w(z) / p(Z)`, and `iwJoint p q n` has density
   `p(Z) / R` with respect to it, `R = (n + 1)⁻¹ (w(z) + Σ_i w(z' i))` (both are positive almost
   everywhere).
3. *Divergence.* `klDiv` is the integral of `log p(Z) − log R` against `iwJoint p q n`
   (`toReal_klDiv_of_measure_eq`, both are probability measures), and the integral of `log R`
   against `iwJoint p q n` is, by the symmetry of 3.1, the integral of `log R` against
   `q ⊗ qⁿ`, which is `L_(n+1)` (the first `n + 1` coordinates of the infinite product have law
   `qⁿ⁺¹`, `Measure.infinitePi_map_restrict`). Integrability of `log R` is step 1 of 2.1.

**Checks.**

- Running example, `n = 1`: the posterior times `q` gives the four points the masses
  `1/8, 1/8, 3/8, 3/8`, and the divergence of `(1/4, 1/8, 3/8, 1/4)` from it is
  `(1/4) log 2 + (1/4) log(2/3) = (1/4) log(4/3) = −L_2`.
- `n = 0`: the statement is `KL(q ‖ posterior) = log p(Z) − L_1`, the identity of 1.4 with
  `r = q`.

*Needs:* 2.1, 3.1; Mathlib `toReal_klDiv_of_measure_eq`, `klDiv`, `Measure.infinitePi_map_restrict`.

### 3.3 The two gaps

Under the hypotheses of 3.2 prove (`klDiv_iwJoint_eq_add_and_iwElbo_le_elbo`) that, with `ρ_n` the
first marginal of `iwJoint p q n` (the law of the selected sample),

    klDiv (iwJoint p q n) (posterior ⊗ qⁿ)
      = klDiv ρ_n posterior + klDiv (iwJoint p q n) (ρ_n ⊗ qⁿ),

and that `L_(n+1) ≤ elbo p ρ_n ≤ log p(Z)` (Domke–Sheldon, Theorem 2 and eq. (8), p. 4, proof
p. 15). The second term is the expected relative entropy of the conditional law of the `n` others
given the selected sample from `qⁿ`, written without a conditional kernel. With 3.2 and the
identity of 1.4, the two gaps are `log p(Z) − elbo p ρ_n = KL(ρ_n ‖ posterior)` and
`elbo p ρ_n − L_(n+1)` the second term.

Route: `posterior ⊗ qⁿ = posterior ⊗ₘ (Kernel.const qⁿ)` and `ρ_n ⊗ qⁿ = ρ_n ⊗ₘ (Kernel.const qⁿ)`
(`Measure.compProd_const`); `iwJoint p q n` is absolutely continuous with respect to `q ⊗ qⁿ`,
hence with respect to `ρ_n ⊗ qⁿ` (the first marginal has a positive density with respect to `q`),
and the log-likelihood ratio splits as `llr ρ_n posterior` at the first coordinate plus
`llr (iwJoint p q n) (ρ_n ⊗ qⁿ)`; integrating gives the identity (Mathlib's
`klDiv_compProd_eq_add` is the same chain rule for composition products). The divergences are
finite by 3.2, so `KL(ρ_n ‖ posterior) ≤ log p(Z) − L_(n+1)`. The identity of 1.4 with `r = ρ_n`
gives the two inequalities. Its hypotheses hold: `ρ_n ≪ q ≪ p`, and
`log (dp/dρ_n) = log w − llr ρ_n q` `ρ_n`-almost everywhere (`Measure.rnDeriv_mul_rnDeriv` with
`p ≪ q`, `Measure.inv_rnDeriv`, `Measure.rnDeriv_pos`, `Measure.rnDeriv_lt_top`), where `log w`
and `llr ρ_n q` are `ρ_n`-integrable because the density of `ρ_n` with respect to `q` is at most
`n + 1`, the density of 3.1 being at most `n + 1` (`TauCeti.integrable_llr_of_ae_le` with the
bound `log (n + 1)`).

**Checks.**

- Running example, `n = 1`: `ρ_1 = (3/8, 5/8)`;
  `KL(ρ_1 ‖ posterior) = (3/8) log(3/2) + (5/8) log(5/6)`, the second term is
  `(1/4) log(4/3) + (1/8) log(2/3) + (3/8) log(6/5) + (1/4) log(4/5)`, both positive, and
  their sum is `(1/4) log(4/3)`, as an exact identity between logarithms of `2, 3, 5`.
- `n = 0`: `ρ_0 = q`, the second term is `0`, and the inequalities read `L_1 ≤ elbo p q ≤ log p(Z)`
  with equality on the left.

*Needs:* 1.4, 3.2; Tau Ceti `TauCeti.integrable_llr_of_ae_le`; Mathlib `Measure.fst`,
`Measure.compProd_const`, `klDiv_compProd_eq_add`, `Measure.rnDeriv_mul_rnDeriv`,
`Measure.inv_rnDeriv`, `Measure.rnDeriv_pos`, `Measure.rnDeriv_lt_top`.

### 3.4 Self-normalized importance sampling and its bias

Copy verbatim `snisEstimator` from ImportanceSamplingAndVarianceReduction 2.1: the
self-normalized average `Σ_{i<n} f(X i ω) w(X i ω) / Σ_{i<n} w(X i ω)`, which is `0` when the
weights sum to `0`, with `w` Tau Ceti's weight (the weight of that roadmap's 1.1).

Under the hypotheses of 3.2, let `t : Z → ℝ` be measurable with `|t z| ≤ C` for all `z`. Prove
(`integral_fst_iwJoint_eq_and_abs_sub_le`):

- `∫ t dρ_n` is the mean of the self-normalized importance sampling estimate
  `snisEstimator p q t (fun i ω ↦ ω i) (n + 1)` over the infinite product (Domke–Sheldon,
  Lemma 4, p. 15);
- the bias of that estimate for the posterior mean `p(Z)⁻¹ ∫ t dp` is at most
  `C √(2 (log p(Z) − L_(n+1)))`.

Route: the first item is the symmetry of 3.1 applied to `t(z) w(z) / R`: averaging over the `n + 1`
positions of the selected sample turns it into `Σ_m t(y m) w(y m) / Σ_m w(y m)`. For the second,
`ρ_n ≪ posterior`, so
`|∫ t dρ_n − ∫ t d posterior| ≤ C ∫ |dρ_n/d posterior − 1| d posterior = C tvDist ρ_n posterior`
(`tvDist_eq_integral_abs_rnDeriv_of_ac`, Mathlib's total variation norm, with values in `[0, 2]`);
Pinsker's inequality in Tau Ceti's form (`TauCeti.etvDist_sq_le_two_mul_klDiv`) bounds it by
`C √(2 KL(ρ_n ‖ posterior))`, and 3.3 bounds the divergence by `log p(Z) − L_(n+1)`. Nonasymptotic
bias bounds for self-normalized importance sampling are outside the scope of
ImportanceSamplingAndVarianceReduction; this one is proved here.

**Checks.**

- Running example, `n = 1`, `t` the indicator of `1`, `C = 1`: the estimate with two samples has
  mean `(0 + 3/4 + 3/4 + 1)/4 = 5/8 = ρ_1{1}`, the posterior mean is `3/4`, and the bias `1/8`
  is below `√((1/2) log(4/3))`, since `(1/8)² = 1/64` and `(1/2) log(4/3) ≥ (1/2)(1 − 3/4) = 1/8`.
- `n = 0`: the estimate is `t(z₀)`, its mean `∫ t dq`, and the bound is Pinsker's inequality for
  `q` and the posterior.

*Needs:* 1.1, 3.1, 3.3; ImportanceSamplingAndVarianceReduction §2.1; Mathlib
`tvDist_eq_integral_abs_rnDeriv_of_ac`; Tau Ceti `TauCeti.etvDist_sq_le_two_mul_klDiv`.

### 3.5 The selected sample converges to the posterior

Under the hypotheses of 3.2 prove (`tendsto_klDiv_fst_iwJoint`) that
`klDiv ρ_n posterior → 0` as `n → ∞`. Domke–Sheldon, p. 4, describe this behaviour in words; the
statement is proved here: `0 ≤ klDiv ρ_n posterior ≤ log p(Z) − L_(n+1)` by 3.3, and the right
side tends to `0` by 2.2. With 3.4, the bias of the self-normalized estimate of every bounded
`t` tends to `0`.

**Checks.**

- Running example: `KL(ρ_1 ‖ posterior) = (3/8) log(3/2) + (5/8) log(5/6) ≤ (1/4) log(4/3)`.
- With `q` the posterior, `w` is constant, `ρ_n = q` for every `n` and the divergence is `0`.

*Needs:* 2.2, 3.3.

### Examples

- Running example with two samples: the selected sample has law `(3/8, 5/8)` against the prior
  guess `(1/2, 1/2)` and the posterior `(1/4, 3/4)`; the largest difference of probabilities of an
  event (half of Mathlib's `tvDist`) falls from `1/4` to `1/8`.

### Dependencies

- §§3.1–3.5 use Layer 1 (§3.3 uses §1.4) and Layer 2 (§3.2 uses §2.1; §3.5 uses §2.2); §3.4
  uses ImportanceSamplingAndVarianceReduction §2.1 (the self-normalized estimate); Mathlib's chain
  rule for relative entropy and total variation; Tau Ceti's Pinsker inequality.

## Layer 4: the greedy layer-wise bound for deep belief networks

### 4.1 Replacing the hidden law

The machines are Tau Ceti's: `TauCeti.RestrictedBoltzmannMachine.Params`, `energy`, `jointLaw`,
`visibleLaw`, `hiddenLaw`, `hiddenKernel` and `visibleKernel` of that namespace (the conditional
kernels are products of Bernoulli laws with logistic means). For a machine `θ` and a probability
measure `q` on the visible configurations (the data law), the aggregated posterior is
`q.bind (hiddenKernel θ)`, the law of the hidden configuration when the visible one is drawn
from `q` and the hidden one from its conditional law.

Let `p'` be a probability measure on the hidden configurations with `p' {h} > 0` for every `h`,
fitting the aggregated posterior at least as well as the hidden law of the machine:

    ∫ h, log (hiddenLaw θ){h} ∂(q.bind (hiddenKernel θ))
      ≤ ∫ h, log p'{h} ∂(q.bind (hiddenKernel θ)).

Prove (`integral_log_visibleLaw_le_bind_visibleKernel`) that the model that draws the hidden
configuration from `p'` and the visible one from `visibleKernel θ` has average log-likelihood at
least that of the machine:

    ∫ v, log (visibleLaw θ){v} ∂q ≤ ∫ v, log (p'.bind (visibleKernel θ)){v} ∂q

(Hinton–Osindero–Teh, §4: eqs. (7)–(8) and the greedy steps, p. 5; eq. (9) and the paragraph
after it, p. 6, where the guarantee is on the expected change of the log probability, footnote 4,
p. 6).

Route (proved here; everything is a finite sum): by Tau Ceti's
`TauCeti.RestrictedBoltzmannMachine.jointLaw_eq_compProd` and
`TauCeti.RestrictedBoltzmannMachine.map_swap_jointLaw_eq_compProd`, `jointLaw θ` is
`visibleLaw θ ⊗ₘ hiddenKernel θ` and its image under the swap is `hiddenLaw θ ⊗ₘ visibleKernel θ`,
so `hiddenKernel θ v` is the posterior of the hidden configuration given `v`. All the masses
involved are positive (`TauCeti.RestrictedBoltzmannMachine.visibleLaw_singleton_pos`,
`hiddenLaw_singleton_pos`, `hiddenKernel_singleton_pos` and `visibleKernel_singleton_pos` of that
namespace). For every `v`, with `Q = hiddenKernel θ v` and `P = visibleKernel θ`,
concavity of `log` gives the evidence lower bound

    log (p'.bind P){v} ≥ Σ_h Q{h} (log p'{h} + log P h {v} − log Q{h}),

with equality for `p' = hiddenLaw θ` because `Q` is then the exact posterior. Subtracting,
`log (p'.bind P){v} − log (visibleLaw θ){v} ≥ Σ_h Q{h} (log p'{h} − log (hiddenLaw θ){h})`;
integrating against `q` turns the right side into the difference of the two sides of the
hypothesis, which is nonnegative.

**Checks.**

- One visible and one hidden unit, `W = log 3`, `b = c = 0` (the standard example of
  RestrictedBoltzmannMachines): `visibleLaw = hiddenLaw = (1/3, 2/3)`. For `q = δ₁` the
  aggregated posterior is `(1/4, 3/4)`; with `p'` equal to it the hypothesis holds (the difference
  of its two sides is `KL((1/4, 3/4) ‖ (1/3, 2/3)) > 0`, as `(3/4)(9/8)³ = 2187/2048 > 1`), and the
  new probability of `v = 1` is `(1/4)(1/2) + (3/4)(3/4) = 11/16 > 2/3`.
- Positivity of `p'` is needed: `p' = δ₀` satisfies the hypothesis in Lean (the term
  `(3/4) Real.log 0` is `0`), but the new probability of `v = 1` is `σ(0) = 1/2 < 2/3`.
- On the grid `p'{1} = a/12`, `a = 1, …, 11`, every `p'` satisfying the hypothesis gives a new
  probability of `v = 1` at least `2/3`.

*Needs:* Tau Ceti `TauCeti.RestrictedBoltzmannMachine.jointLaw_eq_compProd`,
`TauCeti.RestrictedBoltzmannMachine.map_swap_jointLaw_eq_compProd`,
`TauCeti.RestrictedBoltzmannMachine.visibleLaw_singleton_pos`,
`TauCeti.RestrictedBoltzmannMachine.hiddenLaw_singleton_pos`,
`TauCeti.RestrictedBoltzmannMachine.hiddenKernel_singleton_pos`,
`TauCeti.RestrictedBoltzmannMachine.visibleKernel_singleton_pos`; Mathlib `integral_fintype`,
`Measure.bind_apply`, `strictConcaveOn_log_Ioi`.

### 4.2 Adding a layer

Define `transposeParams θ : Params κ ι`, the machine with the roles of the layers exchanged: the
weight between its hidden unit `j` and visible unit `i` is `W i j`, its visible biases are `c`
and its hidden biases are `b`. Since `energy (transposeParams θ) h v = energy θ v h`, the hidden
law of `θ` is the visible law of `transposeParams θ` (the identity behind the tied-weight
initialization of Hinton–Osindero–Teh, §3, p. 3, and §4, step 3, p. 5; proved here by the image of
the Gibbs measure under the swap of coordinates).

Let `θ' : Params κ κ'` be a second machine whose visible units are the hidden units of `θ`, with
`κ'` finite. Prove (`integral_log_visibleLaw_le_dbn`) that if `θ'` fits the aggregated posterior
at least as well as the transposed machine,

    ∫ h, log (visibleLaw (transposeParams θ)){h} ∂(q.bind (hiddenKernel θ))
      ≤ ∫ h, log (visibleLaw θ'){h} ∂(q.bind (hiddenKernel θ)),

then the two-layer deep belief network `(visibleLaw θ').bind (visibleKernel θ)` has average
log-likelihood under `q` at least that of `θ` (Hinton–Osindero–Teh, §4, pp. 5–6: learning the
higher-level machine from the transposed initialization never decreases the log probability of
the data). Route: the identity above and 4.1 with `p' = visibleLaw θ'`, which charges every
configuration (`TauCeti.RestrictedBoltzmannMachine.visibleLaw_singleton_pos`).

**Checks.**

- The biases must be exchanged: for one unit in each layer with `W = log 3`, `b = log 2`,
  `c = 0`, the joint weights of `(v, h) = (0,0), (0,1), (1,0), (1,1)` are `1, 1, 2, 6`, so the
  hidden law is `(3/10, 7/10)`, which is the visible law of the transposed machine; keeping the
  biases in place would give `(1/5, 4/5)`.
- Standard example, `q = δ₁`, `θ'` with one hidden unit, weight `0`, visible bias `log 3` and
  hidden bias `0`: `visibleLaw θ' = (1/4, 3/4)`, the aggregated posterior itself; the hypothesis
  holds as in 4.1 and the network gives `v = 1` the probability `11/16 > 2/3`.

*Needs:* 4.1; Tau Ceti `TauCeti.RestrictedBoltzmannMachine.visibleLaw_singleton_pos`; Mathlib
`Measure.map`, `Equiv.prodComm` (the swap of coordinates).

### Examples

- Stacking. Applied to the second machine `θ'` in place of `θ`, 4.2 has as data law the
  aggregated posterior `r = q.bind (hiddenKernel θ)` of the first machine, a law on the first
  hidden layer. If a third machine `θ''` fits `r.bind (hiddenKernel θ')`, a law on the second
  hidden layer, at least as well as `transposeParams θ'`, then the law
  `(visibleLaw θ'').bind (visibleKernel θ')` of the first hidden layer has average log-likelihood
  under `r` at least that of `visibleLaw θ'`. By the subtraction in the route of 4.1, this says
  that the evidence lower bound of the data with the first recognition kernel `hiddenKernel θ`
  fixed does not decrease; the log-likelihood of the data under the three-layer network can
  decrease. One unit per layer, `q = δ₁`, and machines with weight, visible bias and hidden bias
  `(log 3, 0, 0)`, `(log 3, log 2, 0)`, `(0, log(11/5), 0)`: then `r{1} = 3/4`; the second machine
  fits `r` better than the transposed first, as `(4/5)³(1/5) > (2/3)³(1/3)`; the second
  aggregated posterior gives `1` the mass `11/16`, which the third machine fits exactly; and the
  probability of `v = 1` falls from `7/10` under the two-layer network to
  `1/2 + (67/84)/4 = 235/336` under the three-layer one. Both stay above `2/3`, the probability
  under the first machine, since the log-likelihood dominates that bound.

### Dependencies

- §§4.1–4.2 use no other layer; Tau Ceti's restricted Boltzmann machines (definitions,
  factorizations and positivity of the masses).

## Layer 5: the free-energy view of EM

### 5.1 Global maxima of the free energy

The EM objects are Tau Ceti's `MeasureTheory.Measure.obsLikelihood`,
`MeasureTheory.Measure.obsLogLikelihood` and `MeasureTheory.Measure.missingLaw`, written
`obsLikelihood ρ f`, `obsLogLikelihood ρ f` and `missingLaw ρ f` below. Let `Z` be finite with
measurable singletons, `ρ` a finite measure on `Z`, `Θ` a set of parameters in a type `E`, and
`f : E → Z → ℝ` with `f θ z > 0` for every `θ ∈ Θ` and every `z`. The joint measure at
`θ` is `ρ.withDensity (ofReal ∘ f θ)`, and Neal and Hinton's function `F(q, θ)` is its evidence
lower bound `elbo (ρ.withDensity (ofReal ∘ f θ)) q` for probability measures `q ≪ ρ`
(Neal–Hinton, eq. (2), p. 4, for a finite range of the missing variable and a joint probability
that never vanishes).

The E-step is the identity of 1.4 for this joint measure. Let `ρ ≠ 0`, `θ ∈ Θ` and `q ≪ ρ` a
probability measure, and write `p_θ = ρ.withDensity (ofReal ∘ f θ)`. As `f θ > 0`, `ρ ≪ p_θ`
(`MeasureTheory.withDensity_absolutelyContinuous'`), so `q ≪ p_θ`; on a finite space every
function is integrable for a finite measure (`MeasureTheory.Integrable.of_finite`), so
`log (dp_θ/dq)` is `q`-integrable. The evidence is `p_θ(Z) = obsLikelihood ρ f θ > 0`
(`MeasureTheory.ofReal_integral_eq_lintegral_ofReal`), so the posterior `p_θ / p_θ(Z)` is
`missingLaw ρ f θ` and its logarithm is `obsLogLikelihood ρ f θ`. So 1.4 gives
`F(q, θ) = obsLogLikelihood ρ f θ − KL(q ‖ missingLaw ρ f θ)`, hence
`F(q, θ) ≤ obsLogLikelihood ρ f θ` with equality exactly when `q = missingLaw ρ f θ`
(Neal–Hinton, eq. (3) and Lemma 1, p. 4). The E-step is part of the route below and is not a
separate target.

The M-step is not a target either. Let `ρ ≠ 0` (for `ρ = 0` there is no probability measure
`q ≪ ρ` and `missingLaw ρ f θ'` is `0`). For `θ, θ' ∈ Θ`, `missingLaw ρ f θ'` is a probability
measure absolutely continuous with respect to `ρ`, and the E-step identity at `θ` with
`q = missingLaw ρ f θ'`, together with Tau Ceti's EM identity
`MeasureTheory.Measure.emQ_sub_le_obsLogLikelihood_sub` (whose hypotheses hold on a finite space
with positive densities and `ρ ≠ 0`), gives
`F(missingLaw ρ f θ', θ) = Q(θ | θ') − Q(θ' | θ') + obsLogLikelihood ρ f θ'`, with `Q` the EM
criterion `MeasureTheory.Measure.emQ`. So a parameter is an EM step from `θ'` in the sense of
`MeasureTheory.Measure.IsEMStep` exactly when it maximizes `F(missingLaw ρ f θ', ·)` over `Θ`
(Neal–Hinton, Lemma 2 and Theorem 1, p. 5, where this is read off their definition (2) of `F` as
an expected complete-data log-likelihood plus an entropy).

Let `q⋆ ≪ ρ` be a probability measure and `θ⋆ ∈ Θ`. Prove
(`elbo_le_iff_obsLogLikelihood_le`) that `(q⋆, θ⋆)` maximizes `F(q, θ)` over all probability
measures `q ≪ ρ` and all `θ ∈ Θ` if and only if `θ⋆` maximizes `obsLogLikelihood ρ f` over `Θ`
and `q⋆ = missingLaw ρ f θ⋆` (Neal–Hinton, Theorem 2, p. 6, the global part; the converse and the
identification of `q⋆` are proved here).

Route: by the E-step identity, `F(missingLaw ρ f θ, θ) = obsLogLikelihood ρ f θ ≥ F(q, θ)`.
If `(q⋆, θ⋆)` is a maximizer,
`F(q⋆, θ⋆) ≥ F(missingLaw ρ f θ⋆, θ⋆) = obsLogLikelihood ρ f θ⋆ ≥ F(q⋆, θ⋆)`, so equality holds,
`q⋆ = missingLaw ρ f θ⋆` by the equality case, and
`obsLogLikelihood ρ f θ = F(missingLaw ρ f θ, θ) ≤ F(q⋆, θ⋆) = obsLogLikelihood ρ f θ⋆`. The
missing laws used are probability measures absolutely continuous with respect to `ρ`, since
`ρ ≠ 0` (it dominates `q⋆`) and `f θ > 0`. Conversely,
`F(q, θ) ≤ obsLogLikelihood ρ f θ ≤ obsLogLikelihood ρ f θ⋆ = F(missingLaw ρ f θ⋆, θ⋆)`.

**Checks.**

- `Θ = {θ₁, θ₂}` with `f θ₁ = (1, 3)` and `f θ₂ = (1, 1)` on `{0, 1}`, `ρ` counting measure: the
  observed likelihoods are `4` and `2`, so the maximizers of `F` are `((1/4, 3/4), θ₁)` only, with
  `F = log 4`; the pair `((1/2, 1/2), θ₁)` has `F = (1/2) log 2 + (1/2) log 6 = (1/2) log 12`, and
  the pair `((1/2, 1/2), θ₂)` has `F = log 2`; neither is one.
- `q ≪ ρ` is needed: with `Θ = {θ}`, `ρ = δ₀`, `f θ = 1/2` and `q = δ₁`, Lean's `F(q, θ)` is
  `Real.log 0 = 0`, above `F(missingLaw ρ f θ, θ) = obsLogLikelihood ρ f θ = log(1/2)`.
- Positivity of `f θ` is needed: with `Θ = {θ}`, `ρ` counting measure, `f θ = (0, 1)` and `q`
  uniform, Lean's `F(q, θ) = (1/2) log 2 > 0 = obsLogLikelihood ρ f θ`, so the conditional law
  `(0, 1)` is not a maximizer.
- The M-step identity: with `f θ' = (1, 3)` and `ρ` counting measure, `m = missingLaw ρ f θ'` is
  `(1/4, 3/4)`; for `f θ = (1, 1)`, `F(m, θ) = (1/4) log 4 + (3/4) log(4/3)` and `Q(θ | θ') = 0`;
  for `θ = θ'`, `F(m, θ') = log 4` and `Q(θ' | θ') = (3/4) log 3`. Both differences are
  `log 4 − (3/4) log 3`, the entropy of `m`, although the two values of `F` differ.

*Needs:* 1.3, 1.4; Tau Ceti `MeasureTheory.Measure.obsLikelihood`,
`MeasureTheory.Measure.obsLogLikelihood`, `MeasureTheory.Measure.missingLaw`; Mathlib
`MeasureTheory.withDensity_absolutelyContinuous'`, `MeasureTheory.Integrable.of_finite`,
`MeasureTheory.ofReal_integral_eq_lintegral_ofReal`.

### Examples

- With `Θ` a single parameter and `ρ ≠ 0`, 5.1 says that the unique maximizer of `F` over the
  laws `q ≪ ρ` is the conditional law of the missing values, the equality case of the E-step
  identity. For `ρ = 0` there is no probability measure `q ≪ ρ`, hence no maximizer, and
  `missingLaw ρ f θ = 0`.

### Dependencies

- §5.1 uses §§1.3–1.4; Tau Ceti's EM objects.

## Scope and ownership

This roadmap owns the evidence lower bound identity for a measure proposal absolutely continuous
with respect to the joint measure, the importance-weighted bounds (monotonicity, upper bound,
convergence, equality and strict increase), the identification of Mathlib's posterior with the
normalized joint measure for a likelihood with a density, the augmented proposal of Domke and
Sheldon with its gap identities, the bias bound for self-normalized importance sampling in terms of
the importance-weighted gap and the convergence of the selected sample, the greedy layer-wise bound
for deep belief networks, and the global maxima of the evidence lower bound of an EM model over laws
of the missing values and parameters jointly.

Already in the libraries or stated by other roadmaps, and used above:

- Tau Ceti implements the importance weight and estimate of ImportanceSamplingAndVarianceReduction
  1.1 (`TauCeti.isWeight`, `TauCeti.isEstimator`, `TauCeti.integral_mul_isWeight`), used in
  Layers 1–3. ImportanceSamplingAndVarianceReduction 2.1 owns the self-normalized estimate and its
  consistency; the estimate is copied in 3.4, and its variance theorems are not used.
- Tau Ceti implements the machines and conditional laws of RestrictedBoltzmannMachines 1.1–1.2
  (namespace `TauCeti.RestrictedBoltzmannMachine`), used in Layer 4; that roadmap places deep
  belief networks outside its scope.
- Tau Ceti implements the EM objects and the EM identity of MathematicalStatisticsSemiparametric
  7.1–7.2 (`MeasureTheory.Measure.missingLaw`, `MeasureTheory.Measure.emQ`,
  `MeasureTheory.Measure.emQ_sub_le_obsLogLikelihood_sub`,
  `MeasureTheory.Measure.obsLogLikelihood_le_of_isEMStep`). With the E-step, the EM identity gives
  the M-step reading of EM recalled in 5.1 (Neal–Hinton, Lemma 2 and Theorem 1); it is not
  restated, and the theorem of 5.1 does not use it.
- DenoisingDiffusion 1.1, in Tau Ceti as `TauCeti.klDiv_multivariateGaussian_smul_one`, gives the
  relative entropy between isotropic Gaussian laws with positive variances. That is one of the two
  terms of the evidence lower bound: for a prior probability measure `μ`, a positive finite
  likelihood density `ℓ` with `p = μ.withDensity ℓ` finite, and a probability measure `r ≪ μ` with
  `log ℓ` and `llr r μ` `r`-integrable, `elbo p r = ∫ log ℓ dr − KL(r ‖ μ)`. The Gaussian formula
  gives the second term for a Gaussian proposal and prior; the first depends on the likelihood (with
  `r = μ` and `ℓ` constant `1/2` or `1/4`, the relative entropy is `0` and the bounds are `log(1/2)`
  and `log(1/4)`). Neither is restated here. DenoisingDiffusion's Layer 4 owns the path-space
  variational bound of diffusion models.
- Tau Ceti owns the Donsker–Varadhan variational formula and Pinsker's inequality; the latter is
  used in 3.4.

Prior formalization. The evidence lower bound identity is proved for densities against a
σ-finite reference measure in PaperLib (repository `google-deepmind/formal-papers`, Apache-2.0),
file `PaperLib/InformationTheory/KullbackLeibler/VariationalEntropy.lean`, declaration
`InformationTheory.log_marginal_eq_klDiv_add_variationalELBO`; it is not a dependency of Tau
Ceti, so 1.4 states the identity here, for measures.

Outside the scope: the asymptotic rate of the importance-weighted gap (Domke–Sheldon, Theorem 3);
gradient estimators and reparameterization; the local-maximum part of Neal–Hinton's Theorem 2 and
incremental variants of EM; deep Boltzmann machines and the up-down fine-tuning of deep belief
networks; probabilistic principal component analysis; and every algorithm, program and running
time.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Probability/Kernel/Posterior.lean`: `ProbabilityTheory.posterior` (`κ†μ`, for a finite
  measure `μ` and a finite kernel `κ` on a standard Borel nonempty space),
  `ProbabilityTheory.ae_eq_posterior_of_compProd_eq` (a finite kernel `η` with
  `(κ ∘ₘ μ) ⊗ₘ η = (μ ⊗ₘ κ).map Prod.swap` equals `κ†μ` `(κ ∘ₘ μ)`-almost everywhere). Used in
  1.2. `ProbabilityTheory.posterior_eq_withDensity` (Bayes' formula with the Radon–Nikodym
  derivative of the kernel, under `CountableOrCountablyGenerated`) is the related library form
  that 1.2 does not use.
- `Mathlib/MeasureTheory/Measure/Prod.lean`: `MeasureTheory.lintegral_lintegral_swap` (Tonelli for
  s-finite measures and a.e.-measurable integrands). Used in 1.2, 3.1.
- `Mathlib/Probability/ProductMeasure.lean`: `Measure.infinitePi`,
  `measurePreserving_eval_infinitePi`, `Measure.infinitePi_map_restrict` (for probability
  measures). `Mathlib/Probability/Independence/InfinitePi.lean`: `iIndepFun_infinitePi`. Used in
  1.3, 2.1–2.3, 3.2, 3.4.
- `Mathlib/Probability/StrongLaw.lean`: `ProbabilityTheory.strong_law_ae` (integrable, pairwise
  independent, identically distributed). Used in 2.2.
- `Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean`: `MeasureTheory.lintegral_liminf_le` (Fatou).
  Used in 2.2.
- `Mathlib/Analysis/Convex/Jensen.lean`: `ConcaveOn.le_map_sum` (finite Jensen, for a convex set
  `s` containing the points; used with `s = Set.Ioi 0`), `StrictConcaveOn.lt_map_sum` (its strict
  form, for positive weights and points not all equal).
  `Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean`: `strictConcaveOn_log_Ioi`;
  `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`: `Real.log_le_sub_one_of_pos`
  (`0 < x → log x ≤ x − 1`), `Real.log_lt_sub_one_of_pos` (`0 < x → x ≠ 1 → log x < x − 1`).
  Used in 2.1, 2.3, 4.1. The integral Jensen inequalities of
  `Mathlib/Analysis/Convex/Integral.lean` (`ConcaveOn.le_map_integral`,
  `StrictConcaveOn.ae_eq_const_or_lt_map_average`) require a closed convex set on which the
  function is continuous and are not used: `log` is concave only on the open half-line.
- `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`:
  `MeasureTheory.integral_eq_zero_iff_of_nonneg_ae` (an a.e. nonnegative integrable function has
  integral `0` iff it vanishes a.e.). Used in 2.3.
- `Mathlib/MeasureTheory/Measure/Decomposition/RadonNikodym.lean`: `Measure.rnDeriv_pos'`
  (`μ ≪ ν` gives `0 < dν/dμ` `μ`-a.e.; with `μ = q`, `ν = p` it is the positivity of the weight),
  `Measure.rnDeriv_pos` (`μ ≪ ν` gives `0 < dμ/dν` `μ`-a.e.), `Measure.withDensity_rnDeriv_eq`,
  `Measure.inv_rnDeriv` (`μ ≪ ν` gives `(dμ/dν)⁻¹ = dν/dμ` `μ`-a.e.),
  `Measure.rnDeriv_mul_rnDeriv` (`μ ≪ ν` gives `(dμ/dν)(dν/dκ) = dμ/dκ` `κ`-a.e.);
  `Mathlib/MeasureTheory/Measure/Decomposition/Lebesgue.lean`: `Measure.rnDeriv_lt_top`
  (`dμ/dν < ∞` `ν`-a.e. for σ-finite `μ`), `Measure.singularPart_eq_zero`
  (`μ.singularPart ν = 0 ↔ μ ≪ ν`). Used in 2.1, 2.3, 3.3.
- `Mathlib/MeasureTheory/Measure/GiryMonad.lean`: `Measure.bind`, `Measure.bind_apply`. Used in
  3.1, 4.1. `Mathlib/MeasureTheory/Constructions/Pi.lean`: `Measure.pi`.
  `Mathlib/Data/Fin/Tuple/Basic.lean`: `Fin.removeNth`. Used in 3.1.
- `Mathlib/InformationTheory/KullbackLeibler/Basic.lean`: `InformationTheory.klDiv`,
  `InformationTheory.klDiv_eq_zero_iff`, `InformationTheory.toReal_klDiv_of_measure_eq` (for
  `μ ≪ ν` of equal finite mass, `(klDiv μ ν).toReal = ∫ llr μ ν dμ`),
  `InformationTheory.klDiv_ne_top` (finite for `μ ≪ ν` with `llr μ ν ∈ L¹(μ)`). Used in 1.4, 3.2,
  3.3.
  `Mathlib/InformationTheory/KullbackLeibler/ChainRule.lean`:
  `InformationTheory.klDiv_compProd_eq_add`.
  Used in 3.3.
- `Mathlib/MeasureTheory/Measure/LogLikelihoodRatio.lean`: `MeasureTheory.neg_llr` (for σ-finite
  `μ ≪ ν`, `−llr μ ν = llr ν μ` `μ`-a.e.), `MeasureTheory.llr_smul_right` (for finite `μ ≪ ν` and
  `c ≠ 0, ∞`, `llr μ (c • ν) = llr μ ν − log c` `μ`-a.e.). Used in 1.4.
- `Mathlib/MeasureTheory/Measure/WithDensity.lean`:
  `MeasureTheory.withDensity_absolutelyContinuous'` (`μ ≪ μ.withDensity f` for an a.e.-measurable
  `f` that is nonzero `μ`-a.e.); `Mathlib/MeasureTheory/Function/L1Space/Integrable.lean`:
  `MeasureTheory.Integrable.of_finite`; `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`:
  `MeasureTheory.ofReal_integral_eq_lintegral_ofReal`. Used in 5.1.
- `Mathlib/Probability/Kernel/Composition/MeasureCompProd.lean`: `Measure.compProd`,
  `Measure.compProd_const`. `Mathlib/MeasureTheory/Measure/Prod.lean`: `Measure.fst`. Used in
  1.2, 3.3.
- `Mathlib/MeasureTheory/Measure/TotalVariation/Basic.lean`:
  `MeasureTheory.tvDist_eq_integral_abs_rnDeriv_of_ac` (for finite `μ ≪ ν`,
  `tvDist μ ν = ∫ |1 − dμ/dν| dν`). Used in 3.4.
- `Mathlib/MeasureTheory/Integral/Bochner/SumMeasure.lean`: `integral_fintype`. Used in 4.1.

### From Tau Ceti

- `TauCeti/Probability/ImportanceSampling/Basic.lean`: `TauCeti.isWeight`
  (`isWeight p q x = (p.rnDeriv q x).toReal`), `TauCeti.isEstimator`, and
  `TauCeti.integral_mul_isWeight` (for `p` with a Lebesgue decomposition with respect to `q` and
  `f ∈ L¹(p)`, `∫ f w dq = ∫ f dp − ∫ f d(p.singularPart q)`). Used in 1.1, 1.3, 2.1, 2.3, and
  through 2.1 in every later statement on the bounds.
- `TauCeti/Probability/RestrictedBoltzmannMachine/Basic.lean` and
  `TauCeti/Probability/RestrictedBoltzmannMachine/Laws.lean`, namespace
  `TauCeti.RestrictedBoltzmannMachine`: `Params`, `energy`, `jointLaw`, `visibleLaw`,
  `hiddenLaw`, `hiddenKernel`, `visibleKernel`; `jointLaw_eq_compProd`
  (`jointLaw θ = visibleLaw θ ⊗ₘ hiddenKernel θ`), `map_swap_jointLaw_eq_compProd`
  (`(jointLaw θ).map Prod.swap = hiddenLaw θ ⊗ₘ visibleKernel θ`), and the positivity of every
  singleton mass `visibleLaw_singleton_pos`, `hiddenLaw_singleton_pos`,
  `hiddenKernel_singleton_pos`, `visibleKernel_singleton_pos`. Used in 4.1, 4.2.
- `TauCeti/Statistics/MissingData/EM.lean`: `MeasureTheory.Measure.obsLikelihood`
  (`∫ f θ dρ`), `MeasureTheory.Measure.obsLogLikelihood` (its logarithm),
  `MeasureTheory.Measure.missingLaw` (`ρ.withDensity (ofReal (f θ / obsLikelihood ρ f θ))`). Used
  in 5.1. `MeasureTheory.Measure.emQ`, `MeasureTheory.Measure.IsEMStep` and
  `MeasureTheory.Measure.emQ_sub_le_obsLogLikelihood_sub` (for `f θ`, `f θ'` a.e. nonnegative,
  `obsLikelihood ρ f θ' ≠ 0` when `ρ ≠ 0`, `missingLaw ρ f θ' ≪ missingLaw ρ f θ` and `log (f θ)`,
  `log (f θ')` integrable under `missingLaw ρ f θ'`:
  `obsLogLikelihood ρ f θ − obsLogLikelihood ρ f θ'` equals `Q(θ | θ') − Q(θ' | θ')` plus
  `(klDiv (missingLaw ρ f θ') (missingLaw ρ f θ)).toReal`) are named in the M-step remark of 5.1.
- `TauCeti/InformationTheory/KullbackLeibler/Basic.lean`: `TauCeti.integrable_llr_of_ae_le`
  (for finite `μ ≪ ν`, an integrable a.e. upper bound makes `llr μ ν` integrable). Used in 3.3.
- `TauCeti/InformationTheory/KullbackLeibler/Pinsker.lean`: `TauCeti.etvDist_sq_le_two_mul_klDiv`
  (for probability measures, `etvDist μ ν ^ 2 ≤ 2 klDiv μ ν`, with no absolute continuity
  hypothesis). Used in 3.4.

### From TauCetiRoadmap.ImportanceSamplingAndVarianceReduction

- 2.1: `snisEstimator p q f X n`, copied verbatim, with Tau Ceti's `TauCeti.isWeight` as its
  weight. Used in 3.4.

## References

- Yuri Burda, Roger Grosse and Ruslan Salakhutdinov, *Importance weighted autoencoders*, ICLR
  2016; arXiv:1509.00519, version 4: eqs. (8)–(9), p. 3; Theorem 1, eq. (10), p. 4; proof in
  Appendix A, p. 10.
- Justin Domke and Daniel Sheldon, *Importance weighting and variational inference*, NeurIPS 2018;
  arXiv:1808.09034, version 3: Theorem 1 and eqs. (6)–(7), p. 3; Algorithm 1, eq. (8) and
  Theorem 2, p. 4; proofs in Appendix A.2, pp. 14–15, with Lemma 4, p. 15.
- Diederik P. Kingma and Max Welling, *Auto-encoding variational Bayes*, ICLR 2014;
  arXiv:1312.6114, version 11: §2.1, p. 2; §2.2 and eqs. (1)–(3), p. 3.
- Geoffrey E. Hinton, Simon Osindero and Yee-Whye Teh, *A fast learning algorithm for deep belief
  nets*, Neural Computation 18(7) (2006), 1527–1554; preprint (16 pages) at
  https://www.cs.toronto.edu/~hinton/absps/fastnc.pdf, whose page numbers are used above: §3,
  p. 3; §4 with eqs. (7)–(8) and the greedy steps, p. 5; eq. (9) and footnote 4, p. 6.
- Radford M. Neal and Geoffrey E. Hinton, *A view of the EM algorithm that justifies incremental,
  sparse, and other variants*, in M. I. Jordan (ed.), *Learning in Graphical Models*, Kluwer,
  1998, 355–368; preprint (14 pages) at https://www.cs.toronto.edu/~radford/ftp/emk.pdf, whose
  page numbers are used above: the finite range of the missing variable, §2, p. 3; eqs. (2)–(3)
  and Lemma 1, p. 4; Lemma 2 and Theorem 1, p. 5; Theorem 2, p. 6.
