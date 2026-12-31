<!--tauceti-status:v1 {"roadmap":"EvidenceLowerBound","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.2 klDiv identity for iwJoint; 3.3 two-gap decomposition; 3.4 SNIS mean identification and bias bound in L_(n+1); 3.5 convergence of the selected sample","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"804d90cce55e7e57128f30150b9eecc8473f68feca2be3b49305e11276002c83","roadmap":"EvidenceLowerBound","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: EvidenceLowerBound

This file documents the status of the EvidenceLowerBound roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the five layers are done: the two bounds and their identity, the full importance-weighted theory, the greedy bound for deep belief networks, and the free-energy view of EM. Only the augmented proposal (Layer 3) is partial. Its law is defined and identified with the selection procedure, but none of its gap or bias theorems has landed.

### Named results

- **The evidence lower bound identity** — for a finite model `p` and a probability measure `r ≪ p` with integrable log-weight, the evidence lower bound of `r` plus `KL(r ‖ posterior)` is `log p(Z)`. So the bound lies below the log-evidence and attains it exactly at the posterior ([`elbo_add_toReal_klDiv_eq_log`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/Basic.html#MeasureTheory.Measure.elbo_add_toReal_klDiv_eq_log), [`elbo_eq_log_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/Basic.html#MeasureTheory.Measure.elbo_eq_log_iff)).
- **Convergence of the importance-weighted bounds** — when `p ≪ q`, `q ≪ p` and the log-weight is integrable, `L_k → log p(Z)`. This completes Burda–Grosse–Salakhutdinov with the earlier upper bound and monotonicity ([`tendsto_iwElbo`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/ImportanceWeighted.html#MeasureTheory.Measure.tendsto_iwElbo)).
- **Equality and strict increase** — each `L_k` with `k ≥ 1` equals `log p(Z)` exactly when `q` is the posterior, and the bounds increase strictly in `k` otherwise ([`iwElbo_eq_log_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/ImportanceWeighted.html#MeasureTheory.Measure.iwElbo_eq_log_iff), [`strictMonoOn_iwElbo`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/ImportanceWeighted.html#MeasureTheory.Measure.strictMonoOn_iwElbo)).
- **The greedy layer-wise bound for deep belief networks** — if a second machine fits the aggregated posterior of the hidden units at least as well as the transposed machine, stacking it never lowers the average log-likelihood of the data (Hinton–Osindero–Teh; [`integral_log_visibleLaw_le_dbn`](https://taucetiproject.org/docs/TauCeti/Probability/RestrictedBoltzmannMachine/DeepBeliefNetwork.html#TauCeti.RestrictedBoltzmannMachine.integral_log_visibleLaw_le_dbn)).
- **The global maxima of the free energy** — a pair `(q, θ)` maximises Neal and Hinton's `F(q, θ)` exactly when `θ` maximises the observed-data log-likelihood and `q` is the conditional law of the missing data ([`elbo_le_iff_obsLogLikelihood_le`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/FreeEnergy.html#MeasureTheory.Measure.elbo_le_iff_obsLogLikelihood_le)).

### Notable definitions and infrastructure

- **The augmented proposal** — [`iwJoint`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/Augmented.html#MeasureTheory.Measure.iwJoint) is the law of the selected sample and the `n` others. It is identified with Domke and Sheldon's selection procedure ([`iwJoint_eq_bind`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/Augmented.html#MeasureTheory.Measure.iwJoint_eq_bind)), and its integration formulas reduce everything in Layer 3 to integrals over `qⁿ⁺¹`.
- **Bayes' formula with a likelihood density** — [`posterior_ae_eq_smul_withDensity`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Posterior.html#ProbabilityTheory.posterior_ae_eq_smul_withDensity) identifies Mathlib's posterior almost everywhere with the normalised joint measure. This connects the measure-level bounds here to kernel-level Bayesian models.
- **The gap controls posterior expectations** — for `|t| ≤ C`, [`norm_integral_sub_integral_inv_smul_le_mul_sqrt_log_sub_elbo`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/Basic.html#MeasureTheory.Measure.norm_integral_sub_integral_inv_smul_le_mul_sqrt_log_sub_elbo) bounds `|∫ t dr − ∫ t d posterior|` by `C √(2 (log p(Z) − elbo p r))`. It combines the identity with [Pinsker's inequality for means](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/Pinsker.html#TauCeti.norm_integral_sub_integral_le_mul_sqrt_of_klDiv_le), and it is the bias bound of 3.4 once `r` is the selected-sample law.

### Roadmap coverage

**Layers 1, 2, 4 and 5 are done.** Every milestone from 1.1–1.4, 2.1–2.3, 4.1–4.2 and 5.1 is in the tree index. **Layer 3 is partial.** 3.1 is done, and the probability-measure half of 3.2 is in ([`isProbabilityMeasure_iwJoint`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/Augmented.html#MeasureTheory.Measure.isProbabilityMeasure_iwJoint)). The index has no declaration for the following:

- the relative-entropy identity `klDiv (iwJoint p q n) (posterior ⊗ qⁿ) = log p(Z) − L_(n+1)` (3.2);
- the two-gap decomposition (3.3);
- the identification of `∫ t dρ_n` with the mean of the self-normalised estimate, and the bias bound in terms of `L_(n+1)` (3.4);
- convergence of the selected sample (3.5).

Some supporting pieces are present: chain rules for relative entropy against products and composition-products ([`klDiv_eq_klDiv_fst_add_klDiv_prod`](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/ChainRule.html#TauCeti.klDiv_eq_klDiv_fst_add_klDiv_prod)), and the mean of the self-normalised estimate as an integral against `qⁿ` ([`integral_snisEstimator_infinitePi_eq_integral_pi`](https://taucetiproject.org/docs/TauCeti/Probability/ImportanceSampling/SelfNormalized.html#TauCeti.integral_snisEstimator_infinitePi_eq_integral_pi)).

## The frontier

- **The gap is a relative entropy (3.2)** — prove `klDiv (iwJoint p q n) (posterior ⊗ qⁿ) = ofReal (log p(Z) − L_(n+1))` when `p ≪ q`. The mass statement, the integration formula [`integral_iwJoint`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/Augmented.html#MeasureTheory.Measure.integral_iwJoint) and the split-off form of `L_(n+1)` ([`iwElbo_add_one_eq_integral_prod`](https://taucetiproject.org/docs/TauCeti/Statistics/Bayes/EvidenceLowerBound/Basic.html#MeasureTheory.Measure.iwElbo_add_one_eq_integral_prod)) are in place. What remains is the density computation.
- **The two gaps (3.3)** — split this divergence into `KL(ρ_n ‖ posterior)` plus the conditional term, and deduce `L_(n+1) ≤ elbo p ρ_n ≤ log p(Z)`. The chain rules have landed, so this depends only on 3.2.
- **Self-normalised bias (3.4)** — identify `∫ t dρ_n` with the mean of the self-normalised estimate, which is a symmetrisation of the existing integration formulas. Then feed `ρ_n` into the existing gap-controls-expectations bound, using 3.3 to replace `elbo p ρ_n` by `L_(n+1)`.
- **Convergence of the selected sample (3.5)** — `KL(ρ_n ‖ posterior) → 0` follows from 3.3 squeezed against the now-proved convergence of `L_k`. It is blocked only by 3.3.
