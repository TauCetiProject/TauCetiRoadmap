<!--tauceti-status:v1 {"roadmap":"DimensionOfBrownianPaths","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"McKean's lower bound for closed time sets (2.2) and the dimension-two range for time sets with nonempty interior (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"39ad8e4552d133e63c966c2bd454e4002a407b07009dfb9398d076b397bf1a8a","roadmap":"DimensionOfBrownianPaths","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: DimensionOfBrownianPaths

This file documents the status of the DimensionOfBrownianPaths roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The carriers of Layer 1 are in place, and of Layer 2 only the first step is proved: the uniform upper bound `dimH X(A) ≤ 2 dimH A`. McKean's lower bound, the dimension-two range, the graph (Layer 3) and the level sets and record times (Layer 4) have not begun.

### Named results

- **The uniform dimension bound for Brownian images** — almost surely, for a Brownian motion in a finite-dimensional real inner-product space, the image of every set of times `A ⊆ ℝ≥0` has Hausdorff dimension at most `2 dimH A`, with one null set for all `A`. This is the upper half of McKean's theorem and roadmap target 2.1 ([`IsBrownian.ae_forall_dimH_image_le`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Vector/HausdorffDimension.html#TauCeti.Probability.IsBrownian.ae_forall_dimH_image_le)).
- **Hölder regularity of Brownian paths in `E`** — almost every path of a vector Brownian motion is `γ`-Hölder on every `[0, T]` for every `γ < 1/2`, with one null set for all exponents and horizons. This is the route step (H) in its vector form ([`IsBrownian.ae_exists_holderOnWith`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Vector/Regularity.html#TauCeti.Probability.IsBrownian.ae_exists_holderOnWith)).

### Notable definitions and infrastructure

- **A Hölder image bound below a critical exponent** — if `f` is locally Hölder on `s` of every exponent below `r`, then `dimH f(s) ≤ dimH s / r`. This one-step limit argument is reusable for the graph and record-time bounds of Layers 3 and 4 ([`dimH_image_le_of_locally_holder_on_of_lt`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/HausdorffDimension.html#TauCeti.dimH_image_le_of_locally_holder_on_of_lt)).
- **The carriers** — the vector Brownian motion [`IsBrownian`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Vector/InnerProduct.html#TauCeti.Probability.IsBrownian), its coordinate form [`IsBrownianVector`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Vector/Basic.html#TauCeti.Probability.IsBrownianVector), and the box-counting dimensions [`upperBoxDim`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/BoxCountingDimension.html#TauCeti.upperBoxDim) and [`lowerBoxDim`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/BoxCountingDimension.html#TauCeti.lowerBoxDim) all exist, so every target can be stated as written.
- **The energy criterion and Riesz capacity** — the [energy criterion](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/Energy.html#TauCeti.hausdorffMeasure_eq_top_of_energy_ne_top) and [Riesz capacity](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/RieszCapacity.html#TauCeti.capacity) needed by 2.2 and 3.1 are in the tree. A search for the capacitary dimension formula `dimH_eq_iSup_capacity` found nothing under that name, though [Frostman's lemma](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/Frostman.html#TauCeti.exists_frostman_measure) is present.

### Roadmap coverage

Layer 1 is done: it defines nothing, and every carrier it names exists. Layer 2 is partial: 2.1 is proved, but McKean's equality for closed time sets (2.2) and the dimension-two range (2.3) were not found in the tree. Layers 3 and 4 are untouched. No graph dimension, window-hitting probability, level-set or record-time statement was found.

## The frontier

- **McKean's dimension doubling (2.2)** — prove that almost surely `dimH X(A) ≥ 2 dimH A` for closed `A` with `2 dimH A ≤ d`. The route needs the negative Gaussian moments (G), which come from the chi-distribution results already present, together with a finite-energy measure on `A`. The roadmap takes that measure from the capacitary dimension of compact sets; this search did not find that statement under its roadmap name.
- **Record times (4.4)** — the record times up to `T > 0` have dimension at least `1/2`. Its inputs are scalar Hölder regularity, the reflection principle and the Hölder image bound, and all of them are in the tree, so this is the most self-contained remaining target.
- **The graph upper bounds (3.1, first half)** — show that the box dimension of the graph over `[0, n]` is at most `2 − γ` by a covering count, then let `γ ↑ 1/2`. The lower bound of `3/2` needs the energy argument on the graph.
- **Hitting zero in a window (4.1–4.2)** — prove the `(2/π) arctan √(ε/a)` formula through the reflection principle and polar coordinates. Its bound at every level then feeds the dyadic count for level sets (4.3).
- **The range has dimension two (2.3)** — this follows from 2.1 and 2.2 by countably many rational windows, so it is blocked only on 2.2.
