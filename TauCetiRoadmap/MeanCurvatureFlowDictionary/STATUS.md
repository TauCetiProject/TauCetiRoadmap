<!--tauceti-status:v1 {"roadmap":"MeanCurvatureFlowDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"smooth flows (1.1), similarities (1.2), ancient/eternal flows (1.3), maximal flows (1.6); scaling, radial form, area-ratio bound and plane check in 1.4–1.5","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"204692765850b05ce2d9782b9ba0b7755ed351108a20bbda622e68a174e578bb","roadmap":"MeanCurvatureFlowDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: MeanCurvatureFlowDictionary

This file documents the status of the MeanCurvatureFlowDictionary roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the measure-theoretic start of Layer 1 exists: the Gaussian area of a measure and the Colding–Minicozzi entropy, with their basic structural properties. The tree index has nothing yet for smooth mean curvature flows, self-similar solutions, Brakke flows, Gaussian density, weak set flows or noncollapsed domains, so the four headline statements in the README summary are all still open.

### Named results

- **Entropy of a dimension-zero measure** — the entropy of a measure read in dimension zero equals its total mass, because its Gaussian area tends to that mass at large times ([`coldingMinicozziEntropy_zero_dim`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/GaussianArea.html#MeasureTheory.Measure.coldingMinicozziEntropy_zero_dim), [`tendsto_gaussianArea_zero_dim`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/GaussianArea.html#MeasureTheory.Measure.tendsto_gaussianArea_zero_dim)). This gives λ(S⁰) = 2, the value the roadmap's conventions for λ(S⁻¹) are designed to match.
- **Subadditivity of entropy** — λ(μ + ν) ≤ λ(μ) + λ(ν) ([`coldingMinicozziEntropy_add_le`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/GaussianArea.html#MeasureTheory.Measure.coldingMinicozziEntropy_add_le)). Entropy is also monotone and homogeneous under multiplicity, including infinite multiplicity ([`coldingMinicozziEntropy_smul`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/GaussianArea.html#MeasureTheory.Measure.coldingMinicozziEntropy_smul)).

### Notable definitions and infrastructure

- **Gaussian area in any dimension** — [`gaussianArea`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/GaussianArea.html#MeasureTheory.Measure.gaussianArea) is normalised by the dimension k in which the measure is read, not by the ambient dimension. This is the extension to every k ≥ 0 that 1.5 asks for. It is additive, monotone and homogeneous in the measure, and every later statement about density ratios and the Gaussian density is phrased through it.
- **The Colding–Minicozzi entropy** — [`coldingMinicozziEntropy`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/GaussianArea.html#MeasureTheory.Measure.coldingMinicozziEntropy) is the supremum of Gaussian areas over centres and positive times, with values in [0, ∞]. [`coldingMinicozziEntropy_le_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/GaussianArea.html#MeasureTheory.Measure.coldingMinicozziEntropy_le_iff) turns an entropy bound into a uniform Gaussian-area bound, which is how the area-ratio comparison of 4.1 will use it.

### Roadmap coverage

Layer 1 is partial. Within 1.4 and 1.5, the definitions, monotonicity, additivity and subadditivity, homogeneity and the dimension-zero computation are done. Still missing there are invariance under rigid motions and dilations, the scaling law, the radial form, the area-ratio bound, and the plane and sphere Checks. Sections 1.1–1.3 and 1.6 have not been begun: the index has no mean curvature flow of immersions, no parabolic similarities acting on flows or measures, no ancient, eternal or immortal flows and no maximal flows. Layers 2–6 are untouched. Searches for shrinkers, generalized cylinders, expanders, translators, Brakke flows, area ratios, unit-regular and cyclic flows, weak set and level set flows, mean-convex, two-convex and Andrews domains, necks and surgery found nothing.

## The frontier

- **Finish the Gaussian area and entropy (1.4–1.5)** — prove the scaling law F_(x₀,t₀)(μ) = F_(0,1)(μ_(x₀,√t₀)), the radial form, invariance of λ under rigid motions and dilations, and the area-ratio bound μ(B_ρ) ≤ Λρᵏ ⇒ F ≤ Λ/ω_k. Varifolds §6.3b is the cited model for the proofs.
- **Entropy of a plane** — show that a multiplicity-one n-plane has F_(x₀,t₀) = exp(−d²/(4t₀)) and hence λ = 1. This is one clause of the first headline statement.
- **Entropy and area ratios (4.1)** — the first headline statement: λ(μ) ≤ Λ/ω_n, and conversely R⁻ⁿμ(B_R(y)) ≤ (4π)^(n/2) e^(1/4) λ(μ). It needs the area-ratio bound above, together with a definition of bounded area ratios.
- **Mean curvature flow of immersions (1.1)** — define the flow through the unaveraged mean curvature vector, n times `TauCeti.immersionMeanCurvatureVector`, and check it on the shrinking sphere. Sections 1.2, 1.3 and 1.6 and all of Layer 2 depend on it.
- **Self-shrinkers and generalized cylinders (2.1–2.3)** — the second headline statement: S^j(r) × ℝⁿ⁻ʲ is a shrinker exactly when r² = 2j, and its entropy is λ(Sʲ). It needs 1.1 and the entropy invariances above.
