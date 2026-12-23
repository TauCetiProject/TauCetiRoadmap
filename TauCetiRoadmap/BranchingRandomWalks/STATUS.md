<!--tauceti-status:v1 {"roadmap":"BranchingRandomWalks","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 filtration and branching property, §1.3 comparison with BGW trees, §1.4 extinction and amplification on survival","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"abc2704769589978b4e00f4ae43a5069315f548bfa57b19fa2a7c019e6f00217","roadmap":"BranchingRandomWalks","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: BranchingRandomWalks

This file documents the status of the BranchingRandomWalks roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The spatial field and its path and population measures (§1.1) are built, together with their measurability and integration formulas. Everything from the branching property onward has not begun: the rest of Layer 1, the many-to-one formula, the additive martingale and spine, Biggins's theorem and the speed of the leftmost particle.

### Named results

No headline theorem of the roadmap has landed yet. The results so far are the structural rules of §1.1:

- **The concatenation rule for presence** — an address `u ++ v` is present exactly when `u` is present and `v` is present in the field rooted at `u` ([`present_append`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/Basic.html#TauCeti.BranchingRandomWalk.present_append)). Every ancestor of a present address is present ([`Present.of_prefix`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/Basic.html#TauCeti.BranchingRandomWalk.Present.of_prefix)).
- **The addition rule for positions** — the position of `u ++ v` is that of `u` plus the position of `v` in the subtree field at `u` ([`position_append`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/Basic.html#TauCeti.BranchingRandomWalk.position_append)).
- **Integration over a generation** — expected integrals against the path measure are sums over addresses of integrals restricted to the event that each address is present ([`lintegral_lintegral_pathMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/Basic.html#TauCeti.BranchingRandomWalk.lintegral_lintegral_pathMeasure)). This is the countable-sum form the roadmap asks for before local finiteness is available.

### Notable definitions and infrastructure

- **The field law** ([`fieldLaw`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/Basic.html#TauCeti.BranchingRandomWalk.fieldLaw)) puts independent families of law `L` at every finite list of naturals, unused addresses included. This is the convention §1.2 and the density calculation of §3.4 depend on.
- **The path measure** ([`pathMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/Basic.html#TauCeti.BranchingRandomWalk.pathMeasure)) and its terminal projection, **the population measure** ([`population`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/Basic.html#TauCeti.BranchingRandomWalk.population)), count particles with multiplicity and allow infinite mass. They are the objects the many-to-one formula and the additive martingale will integrate against.
- **The subtree field** ([`subtree`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/Basic.html#TauCeti.BranchingRandomWalk.subtree)) is the shift `ω ↦ (v ↦ ω(u ++ v))`, already measurable. The branching property of §1.2 is a statement about its law.

### Roadmap coverage

Layer 1 is partial. §1.1 is done, including its checks: unit masses at time zero, and the shared-sign twins giving a double mass in the [first population](https://taucetiproject.org/docs/TauCeti/Examples/Probability/BranchingRandomWalk.html#TauCeti.Examples.BranchingRandomWalk.population_one_twins). §1.2 (filtration and branching at a generation), §1.3 (comparison with Bienaymé–Galton–Watson trees) and §1.4 (extinction via the generating function with mass at infinity) have not started. A search of the tree index for the filtration, the branching property, pruning comparisons and extinction in this namespace found nothing. Layers 2, 3, 4 and 5 are untouched. The tree index has no offspring intensity, many-to-one identity, additive martingale, spine construction, Biggins criterion or leftmost-particle speed for this field.

## The frontier

- **Branching at a generation (§1.2)** — define the filtration of families at addresses of length less than `n`, show it generates the field σ-algebra, and prove that the subtree fields at generation `n` are independent copies of the field law conditional on that filtration. Everything downstream depends on this.
- **Extinction and amplification (§1.4)** — prove that the probability of an empty generation is the iterated generating function at zero, with `s^∞ = 0` below one. Then prove the fixed-point and amplification statements when the mean offspring exceeds one. Needs §1.2.
- **Offspring intensity and tilt (§2.1)** — Campbell's identity for the sum over slots and the tilted probability law `ν_t`. This needs only §1.1 and can start now.
- **Many-to-one for paths (§2.2)** — the path identity against a single random walk with increments of law `ν_t`, plus the untilted identity `E Σ e^{-tV(u)} = m(t)^n` for every real `t`. Needs §1.2 and §2.1.
- **Comparison with Bienaymé–Galton–Watson trees (§1.3)** — identify the pruned degree field with the present addresses under the finite, initial-segment hypothesis, and show that its law is the Bienaymé–Galton–Watson law of the child count. The tree index already holds the supplier law, [`bgwLaw`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Tree.html#MeasureTheory.Measure.bgwLaw), built by pruning independent degrees, so what remains is the comparison itself.
