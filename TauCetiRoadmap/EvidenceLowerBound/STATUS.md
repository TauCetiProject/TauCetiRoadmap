<!--tauceti-status:v1 {"roadmap":"EvidenceLowerBound","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: Bayes' formula with a likelihood density, identifying Mathlib's posterior with the normalised joint measure a.e.","state":"partial"},{"id":"Layer 2","remaining":"2.2 convergence of L_k to log p(Z); 2.3 equality iff q is the posterior, and strict increase","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"804d90cce55e7e57128f30150b9eecc8473f68feca2be3b49305e11276002c83","roadmap":"EvidenceLowerBound","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: EvidenceLowerBound

This file documents the status of the EvidenceLowerBound roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The evidence lower bound, its identity with the posterior gap, and the first two theorems on importance-weighted bounds (the upper bound and monotonicity) are proved. Layers 1 and 2 are partial: Layer 1 lacks Bayes' formula with a likelihood density, and Layer 2 lacks convergence and the equality and strict-increase theorem. Layers 3 to 5 (the augmented proposal, deep belief networks, and EM as free-energy maximisation) have not begun.

### Named results

- **The evidence lower bound identity** — for a finite model `p` and a probability measure `r ≪ p` with integrable log-weight, the evidence lower bound of `r` plus `KL(r ‖ posterior)` equals `log p(Z)`, and this relative entropy is finite ([`elbo_add_toReal_klDiv_eq_log`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/Basic.html#MeasureTheory.Measure.elbo_add_toReal_klDiv_eq_log)).
- **The evidence lower bound and its equality case** — under the same hypotheses the bound lies below `log p(Z)` ([`elbo_le_log`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/Basic.html#MeasureTheory.Measure.elbo_le_log)), with equality exactly when `r` is the posterior ([`elbo_eq_log_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/Basic.html#MeasureTheory.Measure.elbo_eq_log_iff)).
- **The importance-weighted upper bound** — for `q ≪ p` with integrable log-weight, every `L_k` with `k ≥ 1` is at most the log-evidence, without assuming `p ≪ q` ([`iwElbo_le_log`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/ImportanceWeighted.html#MeasureTheory.Measure.iwElbo_le_log)).
- **Monotonicity of the importance-weighted bounds** — for σ-finite `p`, averaging more weights never makes the bound worse: `k ↦ L_k` is monotone on `k ≥ 1` ([`monotoneOn_iwElbo`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/ImportanceWeighted.html#MeasureTheory.Measure.monotoneOn_iwElbo)).

### Notable definitions and infrastructure

- **The two bounds** — the evidence lower bound [`elbo`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/Basic.html#MeasureTheory.Measure.elbo) and the importance-weighted bound [`iwElbo`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/Basic.html#MeasureTheory.Measure.iwElbo), built on the infinite product of the proposal. Their junk values at `k = 0` and for a zero model are pinned down, and `L_1` is the evidence lower bound of `q` itself ([`iwElbo_one`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/Basic.html#MeasureTheory.Measure.iwElbo_one)).
- **Jensen for the average weight** — because `log` is concave only on the open half-line, Mathlib's integral Jensen inequality does not apply directly. [`integral_log_isEstimator_one_le_log_integral`](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/Log.html#TauCeti.integral_log_isEstimator_one_le_log_integral) supplies the tangent-line version, together with integrability of the log of the average weight.

### Roadmap coverage

- **Layer 1** is partial. The weights and estimates (1.1), the two bounds (1.3) and the identity (1.4) are proved. Bayes' formula with a likelihood density (1.2) is not in the tree index. Tau Ceti does have Bayes' formula at atoms of the observation space, for example [`posterior_apply_of_ne_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Posterior.html#ProbabilityTheory.posterior_apply_of_ne_zero), but not the almost-everywhere density statement.
- **Layer 2** is partial. 2.1 is proved as two theorems, with monotonicity under a σ-finite rather than a finite model. Convergence (2.2) and the equality and strict-increase theorem (2.3) were not found.
- **Layers 3, 4 and 5** are untouched. No declarations for the augmented law, the greedy deep-belief-network bound or the free-energy view of EM were found. Their suppliers exist: the self-normalised estimate, restricted Boltzmann machines with visible kernels, and the EM objects `missingLaw` and `obsLikelihood`.

## The frontier

- **Convergence to the log-evidence (2.2)** — prove that `L_k → log p(Z)` when `p ≪ q`, `q ≪ p` and `log w` is integrable. The README's route uses the strong law for the weights and their logarithms, then Fatou's lemma for the lower half; the upper half is already proved in 2.1.
- **Equality and strict increase (2.3)** — prove that `L_k = log p(Z)` exactly when `q` is the posterior, and that the bounds increase strictly when `p ≪ q` and `q` is not the posterior. This needs the equality case of the tangent-line Jensen step and an independence argument showing that the weight is constant.
- **Bayes' formula with a likelihood density (1.2)** — identify Mathlib's posterior with the normalised joint measure almost everywhere via Tonelli and `ae_eq_posterior_of_compProd_eq`. Nothing else in the roadmap depends on it.
- **The free-energy view of EM (5.1)** — it needs only the evidence lower bound and its identity, both now available, plus Tau Ceti's EM objects. This makes it the most accessible new layer.
- **The augmented proposal (3.1–3.2)** — define the law of the selected sample and the others, and prove that the gap `log p(Z) − L_(n+1)` is a relative entropy. 3.2 rests on 2.1; the convergence statement of 3.5 waits on 2.2.
