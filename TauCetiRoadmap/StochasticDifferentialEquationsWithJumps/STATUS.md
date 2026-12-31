<!--tauceti-status:v1 {"roadmap":"StochasticDifferentialEquationsWithJumps","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§§1.2–1.6: the compensated integral, localization and uniqueness, compensated sums, the semimartingale identification, Itô's formula with jumps","state":"partial"},{"id":"Layer 2","remaining":"existence for square-integrable initial values, L² stability and pathwise uniqueness, arbitrary initial values","state":"untouched"},{"id":"Layer 3","remaining":"Markov kernels, vanishing at infinity, the generator martingale, the symbol of Lévy-driven equations","state":"untouched"},{"id":"Layer 4","remaining":"identification with the Lévy-type operators and martingale problem of MarkovProcesses","state":"untouched"}],"readme_sha":"8324208776d941ea3a1d138e645116f5092a1eb052afe9201701d3c00a64aa5d","roadmap":"StochasticDifferentialEquationsWithJumps","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: StochasticDifferentialEquationsWithJumps

This file documents the status of the StochasticDifferentialEquationsWithJumps roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's foundation, §1.1, is done: filtered Poisson random measures and the compensation formula in the σ-finite case. The rest of Layer 1 (the compensated integral, its localization, compensated sums, the semimartingale identification and Itô's formula with jumps) has not begun, and neither have Layers 2–4 on strong solutions, Markov theory and the bridge to MarkovProcesses.

### Named results

- **The compensation formula** — for a Poisson random measure relative to a filtration with σ-finite mark measure `ν`, and any nonnegative predictable integrand `H`, the expectations of `∫ H dN` and `∫ H ds dν` agree ([`IsFilteredPoissonRandomMeasure.lintegral_lintegral_eq_of_measurable_predictable`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Filtered.html#TauCeti.Probability.IsFilteredPoissonRandomMeasure.lintegral_lintegral_eq_of_measurable_predictable)). The outside source it is upstreamed from had this only for finite `ν`.
- **The compensation formula for integrable integrands** — the same identity for real predictable `h` with `𝔼 ∫_K ‖h‖ ds dν < ∞` on a measurable window `K` such as `(0, t] × E`, both sides finite ([`IsFilteredPoissonRandomMeasure.integral_setIntegral_eq_of_stronglyMeasurable_predictable`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Filtered.html#TauCeti.Probability.IsFilteredPoissonRandomMeasure.integral_setIntegral_eq_of_stronglyMeasurable_predictable)).

### Notable definitions and infrastructure

- **Filtered Poisson random measures** ([`IsFilteredPoissonRandomMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Filtered.html#TauCeti.Probability.IsFilteredPoissonRandomMeasure)): a Poisson random measure of intensity `ds ⊗ ν` whose restriction to `[0, t] × E` is known at time `t` and whose restriction to `(t, ∞) × E` is independent of it. This is the driving noise of every later layer. An [equivalent form through masses of measurable sets](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Filtered.html#TauCeti.Probability.isFilteredPoissonRandomMeasure_iff_forall_measurableSet) makes it easy to check, and every Poisson random measure is one [for its own history](https://taucetiproject.org/docs/TauCeti/Probability/PointProcess/Poisson/Filtered.html#TauCeti.Probability.IsPoissonRandomMeasure.isFilteredPoissonRandomMeasure_restrictFiltration).
- **Random measures as kernels**: a random measure with σ-finite intensity agrees almost everywhere with an s-finite kernel ([`Measure.exists_isSFiniteKernel_ae_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMeasure/Intensity.html#MeasureTheory.Measure.exists_isSFiniteKernel_ae_eq)). This is what lets integrals against `N` be handled with kernel and Fubini-type tools.

### Roadmap coverage

Layer 1 is partial: §1.1 is done, including its bullet on integrable signed integrands. §§1.2–1.6 are untouched. The tree has no compensated integral (`IsCompensatedPoissonIntegral`), no elementary Poisson integrands, no compensated-sum martingale for predictable integrands and no jump Itô process. Existing results about compensated integrals of deterministic integrands against a Poisson random measure do not cover them. The only Itô formula present is the Brownian one. Layers 2 (strong solutions), 3 (Markov kernels, vanishing at infinity, generator, Lévy-driven symbols) and 4 (the bridge to MarkovProcesses) are untouched: none of their named theorems or definitions appears in the tree.

## The frontier

- **The square-integrable compensated integral (§1.2)** — define elementary Poisson integrands and `IsCompensatedPoissonIntegral`, then prove existence with the `L²` isometry and the martingale property for integrands of finite mean energy. It needs §1.1, now available, and Doob's inequality from GeneralTheoryOfProcesses §2.1.
- **Compensated sums (§1.4)** — show that `∫ W dN − ∫ W ds dν` is a martingale for predictable `W` of finite mean `L¹` energy. The martingale half follows from the integrable compensation formula already proved. Identifying it with the compensated integral waits on §1.3.
- **Localization and uniqueness (§1.3)** — the Lenglart bound, indistinguishability of two compensated integrals, and existence for almost surely finite energy. This rests on §1.2.
- **Itô's formula with jumps (§1.6)** — needs §§1.3–1.5 and SemimartingaleIntegration's Itô formula, purely discontinuous martingales and brackets.
- **Strong solutions (Layer 2)** — existence for square-integrable initial values, the `L²` stability bound, and the extension to arbitrary `ℱ_0`-measurable initial values. All of it is blocked on §§1.2–1.3.
