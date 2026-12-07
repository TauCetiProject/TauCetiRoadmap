<!--tauceti-status:v1 {"roadmap":"RestrictedBoltzmannMachines","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"jointLaw, visibleLaw, hiddenLaw and positivity; jointLaw_eq_compProd; visibleLaw_eq_gibbs_freeEnergy","state":"partial"},{"id":"Layer 2","remaining":"condStat and the gradient of the average log-likelihood via hasFDerivAt_logPartition","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"3360b2e06e702b13f2936b621d6a8b02e10f34acacb3f51f582240cd6ae4429f","roadmap":"RestrictedBoltzmannMachines","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: RestrictedBoltzmannMachines

This file documents the status of the RestrictedBoltzmannMachines roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first layer has been started. The machine, its two block conditionals and its free energy are defined, and their closed forms are proved for individual configurations. The joint, visible and hidden laws are not yet defined as measures, so the measure-level statements of Layer 1 are open. Layers 2 to 5 have not begun.

### Named results

- **The closed form of the block conditionals**: given the visible configuration, the hidden configuration `h` has probability `Π_i σ(±hiddenField θ v i)`, with sign `+` where `h i` is on, so the hidden units are independent logistic units ([`hiddenKernel_real_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/RestrictedBoltzmannMachine/Basic.html#TauCeti.RestrictedBoltzmannMachine.hiddenKernel_real_singleton)). The visible side is the same statement with the layers exchanged ([`visibleKernel_real_singleton`](https://taucetiproject.org/docs/TauCeti/Probability/RestrictedBoltzmannMachine/Basic.html#TauCeti.RestrictedBoltzmannMachine.visibleKernel_real_singleton)).
- **The conditional as a normalised Boltzmann weight**: the hidden kernel at `v` gives `h` the mass `exp(−E(v, h)) / Σ_h' exp(−E(v, h'))` ([`hiddenKernel_real_singleton_eq_exp_div`](https://taucetiproject.org/docs/TauCeti/Probability/RestrictedBoltzmannMachine/Basic.html#TauCeti.RestrictedBoltzmannMachine.hiddenKernel_real_singleton_eq_exp_div)). This is the pointwise content of the disintegration `jointLaw_eq_compProd` in 1.2.
- **The free-energy identity**: summing the Boltzmann weight over the hidden layer gives `exp(−F(v))`, where `F(v) = −b · v − Σ_i log(1 + exp(hiddenField θ v i))` ([`sum_exp_neg_energy_eq_exp_neg_freeEnergy`](https://taucetiproject.org/docs/TauCeti/Probability/RestrictedBoltzmannMachine/Basic.html#TauCeti.RestrictedBoltzmannMachine.sum_exp_neg_energy_eq_exp_neg_freeEnergy)). This is the unnormalised form of the visible law in 1.3.

### Notable definitions and infrastructure

- **Parameters and the sufficient statistic**: [`Params`](https://taucetiproject.org/docs/TauCeti/Probability/RestrictedBoltzmannMachine/Basic.html#TauCeti.RestrictedBoltzmannMachine.Params) is a Euclidean space indexed by weights and the two families of biases, and the energy is minus its inner product with [`suffStat`](https://taucetiproject.org/docs/TauCeti/Probability/RestrictedBoltzmannMachine/Basic.html#TauCeti.RestrictedBoltzmannMachine.suffStat) ([`energy_eq_neg_inner_suffStat`](https://taucetiproject.org/docs/TauCeti/Probability/RestrictedBoltzmannMachine/Basic.html#TauCeti.RestrictedBoltzmannMachine.energy_eq_neg_inner_suffStat)). This puts the machine in the exponential-family form that the gradient computation of 2.1 starts from.
- **The block kernels**: [`hiddenKernel`](https://taucetiproject.org/docs/TauCeti/Probability/RestrictedBoltzmannMachine/Basic.html#TauCeti.RestrictedBoltzmannMachine.hiddenKernel) and [`visibleKernel`](https://taucetiproject.org/docs/TauCeti/Probability/RestrictedBoltzmannMachine/Basic.html#TauCeti.RestrictedBoltzmannMachine.visibleKernel) are Markov kernels. They are the building blocks of the block updates of Layer 3 and of the visible chain.
- **Factoring over `{0, 1}` configurations**: [`sum_exp_sum_bit_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/QuadraticBinary/Exp.html#TauCeti.sum_exp_sum_bit_mul) says that a sum of exponentials of a linear form factors as `Π_i (1 + exp x_i)`. [`prod_sigmoid_ite_eq_exp_div`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/QuadraticBinary/Exp.html#TauCeti.prod_sigmoid_ite_eq_exp_div) is its normalised counterpart, and the two are the general computations behind both closed forms.

### Roadmap coverage

Layer 1 is partial. Of 1.1, the parameters and the energy are in place, but `jointLaw`, `visibleLaw`, `hiddenLaw` and their positivity are not. Of 1.2, the fields, the two Markov kernels and their closed forms are in place, but the theorem `jointLaw_eq_compProd` relating them to the joint law is not. Of 1.3, the free energy and the hidden-layer summation are proved, but `visibleLaw_eq_gibbs_freeEnergy` is not. Layers 2, 3, 4 and 5 are untouched.

## The frontier

- **The laws of the machine (1.1)**: define `jointLaw θ = gibbs (energy θ) 1`, using the Gibbs measure that SimulatedAnnealing 3.1 provides, and its two marginals, and prove that every configuration has positive mass.
- **Conditional independence as a measure identity (1.2)**: prove `jointLaw θ = visibleLaw θ ⊗ₘ hiddenKernel θ` and its swapped form. The pointwise formula for the kernel as a normalised Boltzmann weight is already proved, so this needs `Measure.compProd_apply_prod` and the laws above.
- **The visible law as a Gibbs law (1.3)**: prove `visibleLaw_eq_gibbs_freeEnergy`. Since the hidden layer already sums out to `exp(−F(v))`, what remains is normalisation.
- **The gradient of the log-likelihood (2.1)**: the sufficient statistic is in the required shape. Still to come are `condStat`, the two means and the application of `hasFDerivAt_logPartition` from MathematicalStatisticsFoundations 3.3.
- **Block Gibbs reversibility and representational power (Layers 3 and 5)**: both depend only on Layer 1, so they can start once 1.2 and 1.3 are done.
