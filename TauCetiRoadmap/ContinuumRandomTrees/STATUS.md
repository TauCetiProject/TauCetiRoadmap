<!--tauceti-status:v1 {"roadmap":"ContinuumRandomTrees","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Vervaat's theorem (5.5): combine the uniform-tree contour limit with the excursion characterization of uniform contour limits","state":"partial"}],"readme_sha":"254cb919b3a608ea73e603c545fe11ce476eac805f11fd717b7341435995ebea","roadmap":"ContinuumRandomTrees","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: ContinuumRandomTrees

This file documents the status of the ContinuumRandomTrees roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The summit is proved. Aldous's theorem now holds for critical offspring laws of finite variance and span `1`, along with the three invariance principles that lead to it. Layers 1 to 4 are done. Layer 5 lacks only Vervaat's theorem (5.5), whose two halves are both in the index but have not been combined.

### Named results

- **Aldous's theorem** — the Bienaymé–Galton–Watson tree conditioned to have `n` vertices, with distances scaled by `n^(−1/2)` and uniform vertex measure, converges in distribution to the continuum random tree in the rooted Gromov–Hausdorff–Prokhorov space ([`tendsto_integral_scaledTreeClass_sizeConditionedLaw_crtMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/ContinuumRandomTree.html#MeasureTheory.Measure.tendsto_integral_scaledTreeClass_sizeConditionedLaw_crtMeasure)).
- **The joint invariance principle** — the conditioned tree's Łukasiewicz path, height function and contour function, rescaled, converge jointly to multiples of the Vervaat transform of a Brownian bridge ([`tendsto_integral_lukasiewiczPath_heightFunction_contourFunction_sizeConditionedLaw_vervaat`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/JointLimit.html#MeasureTheory.Measure.tendsto_integral_lukasiewiczPath_heightFunction_contourFunction_sizeConditionedLaw_vervaat)).
- **The Łukasiewicz bridge** — independent offspring numbers conditioned to sum to `n − 1` give an interpolated path that, divided by `σ √n`, converges to the Brownian bridge ([`tendsto_integral_interpolate_lukasiewiczPath_cond`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/LukasiewiczBridge.html#MeasureTheory.Measure.tendsto_integral_interpolate_lukasiewiczPath_cond)).
- **Coded trees are real trees** — this is Le Gall's Theorem 2.2: for `g ≥ 0` vanishing at `0` and `1`, `T_g` is a compact real tree ([`isRealTree_codedTree`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/RealTree/CodedTree.html#TauCeti.isRealTree_codedTree)).
- **The Brownian bridge has a unique minimum** — this is Vervaat's Lemma 0, which makes the Vervaat transform almost surely continuous at the bridge and so carries the bridge limit to the excursion limit ([`IsBrownianBridge.ae_existsUnique_argmin`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Bridge/Minimum.html#TauCeti.IsBrownianBridge.ae_existsUnique_argmin)).

### Notable definitions and infrastructure

- **The continuum random tree** ([`crtClass`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/ContinuumRandomTree.html#TauCeti.crtClass), [`crtMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/ContinuumRandomTree.html#TauCeti.crtMeasure)). It is the rooted class of `T_{2e}` together with its law under the Vervaat transform of the bridge. It is almost surely a real tree whose mass measure has full support, and [its diameter has the law of `2 max d_e`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/ContinuumRandomTree.html#TauCeti.IsBrownianBridge.map_diam_crtMeasure).
- **The height process of a critical forest.** The walk and the height process converge jointly to a Brownian motion and a multiple of that motion minus its running minimum ([`tendstoInDistribution_interpolate_forestWalk_prodMk_forestHeight`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/BrownianLimit.html#MeasureTheory.Measure.tendstoInDistribution_interpolate_forestWalk_prodMk_forestHeight)). Transferred to the size-conditioned tree, this gives the height half of the joint limit.
- **Uniform contours and the excursion.** Any limit in law of the rescaled contours of uniform plane trees is a normalized excursion ([`isNormalizedExcursion_of_tendstoInDistribution_contourFunction`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianMotion/Excursion/PlaneTree.html#TauCeti.PlaneTree.isNormalizedExcursion_of_tendstoInDistribution_contourFunction)). This is the marginal half of 5.5's route.

### Roadmap coverage

- **Layers 1 to 4 are done.** These cover real trees with the four-point and `Λ`-tree characterizations and Gromov–Hausdorff closedness, coded trees with their Lipschitz bounds, measurability and scaling, plane trees compared with their coded trees, and the Vervaat transform, the bridge, the excursion and the CRT.
- **Layer 5 is done except for 5.5.** The Łukasiewicz bridge (5.1), the conditioned Łukasiewicz path (5.2), the joint height and contour limit (5.3) and Aldous's theorem (5.4) are proved as the README states them. Vervaat's theorem (5.5), that the Vervaat transform of a Brownian bridge is a normalized excursion, has no declaration. A search for `isNormalizedExcursion` together with `vervaat` finds none.

## The frontier

- **Vervaat's theorem (5.5).** What remains is the final assembly. The uniform plane tree's contour converges to a multiple of the Vervaat transform of the bridge ([the uniform case of the joint limit](https://taucetiproject.org/docs/TauCeti/Examples/Probability/GaltonWatson/JointLimit.html#TauCeti.Examples.GaltonWatsonJointLimit.tendsto_integral_lukasiewiczPath_heightFunction_contourFunction_uniformOn)), and any limit of those contours is a normalized excursion. With the scalings matched, the two give `IsBrownianBridge.isNormalizedExcursion_vervaat`, and with it the roadmap is complete.
