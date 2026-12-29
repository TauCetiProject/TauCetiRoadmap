<!--tauceti-status:v1 {"roadmap":"UMDSpaces","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the randomized Haar estimates with β⁺ and β⁻ for general Lᵖ functions on a grid of the line (finite Haar sums are done)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"Garling's lower randomized estimate for real ℓ¹ and its transfer to real L¹(ν)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"multiplicativity of Stein constants over tensor products and the lower growth c(p,q)ᵏ ≤ βᵣ⁺ on Qiu's iterates","state":"partial"}],"readme_sha":"76d92beb9166059328d5106f49780019cca40be30831399b885801c782559c02","roadmap":"UMDSpaces","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: UMDSpaces

This file documents the status of the UMDSpaces roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 3 and 5 are done: the finite tests, Burkholder's computation βₚ(H) = p★−1, and tangency and decoupling. Layers 2, 4 and 6 are each partial. Layer 2 lacks the randomized Haar estimates for general functions on the line, Layer 4 lacks Garling's ℓ¹ estimate, and Layer 6 lacks the multiplicativity of Stein constants that would show Qiu's reflexive space fails UMD.

### Named results

- **The Hilbert-space UMD constant** — every nonzero real or complex inner product space has βₚ exactly p★−1 for all p > 1 ([`beta_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Hilbert/Basic.html#TauCeti.UMD.beta_hilbert)). The value stays p★−1 for Hilbert-valued Lᑫ(ν; H) whenever q lies between 2 and p ([`beta_hilbertLp_real_between`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Hilbert/Bochner.html#TauCeti.UMD.beta_hilbertLp_real_between)), and it is sharp even for deterministic rank-one operator contractions.
- **Complex interpolation of the UMD constant** — on Calderón's space [X₀, X₁]_θ, βₚ is at most βₚ₀(X₀)^(1−θ) βₚ₁(X₁)^θ at the interpolated exponent ([`beta_complexMethodSpace_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Interpolation.html#TauCeti.UMD.beta_complexMethodSpace_le)). The same bound holds on the Lions–Peetre second mean space.
- **UMD through the Haar system** — for 1 < p < ∞, the Haar projections of any compatible shifted dyadic grid on the line are unconditional in Bochner Lᵖ exactly when βₚ is finite ([`beta_ne_top_iff_gridHaarProjectionFamily_unconditional`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/HaarBasis/Line/Characterization.html#TauCeti.UMD.beta_ne_top_iff_gridHaarProjectionFamily_unconditional)), and the Haar multiplier norm equals βₚ. The same holds on [0,1).
- **Stein's inequality** — on a σ-finite filtration, randomizing the conditional expectations Eⱼfⱼ costs at most the upper randomized constant β⁺ against the randomized fⱼ ([`rademacherELpNorm_le_of_isRelativeCondExp`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Stein.html#TauCeti.UMD.RandomBound.rademacherELpNorm_le_of_isRelativeCondExp)). Extrapolation adds the strong maximal, Hardy and weak (1,1) forms.
- **Reflexivity of UMD spaces** — a finite upper randomized bound at one exponent forces reflexivity over ℝ or ℂ, and hence superreflexivity ([`RandomBound.surjective_inclusionInDoubleDual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Reflexive.html#TauCeti.UMD.RandomBound.surjective_inclusionInDoubleDual)). Cotype on Paley–Walsh paths alone also forces reflexivity.

### Notable definitions and infrastructure

- [The UMD constant βₚ](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Basic.html#TauCeti.UMD.beta) is the least Paley–Walsh phase bound. It controls predictable contractions on every σ-finite filtration with the same constant, and it is the Haar multiplier norm on both [0,1) and the line.
- [The optimal randomized constants](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Constants.html#TauCeti.UMD.betaRandom) β⁺ and β⁻ are each at most βₚ, and their product is at least βₚ. They drive Stein's inequality, reflexivity, and the randomized Haar bounds for finite sums on the line.
- [The Stein constant of a family](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/SteinConstant.html#TauCeti.steinConstant) measures what conditioning scalar coefficients costs from L∞ to L¹. It is [at most β⁺ for 1-unconditional families](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Coordinates.html#TauCeti.UMD.steinConstant_le_betaRandom), and on the first Qiu block it is at least the norm of Qiu's projection. This is the quantity that should detect failure of UMD in iterated mixed norms.

### Roadmap coverage

- **Layers 1, 3 and 5** are done.
- **Layer 2** is done apart from one item. Projection-family multipliers, the conditional-difference decomposition and the Haar characterization with least constant βₚ on [0,1) and on the line are in. Randomized estimates are in for the full signed expansion on [0,1), but on the line only for finite Haar sums.
- **Layer 4** is done apart from Garling's estimate. It has duality, quotients, ℓᵖ and Bochner sums, both interpolation methods, βₚ(Lᑫ(H)) = p★−1, the ℓ∞ᴺ and ℓ¹ᴺ growth bounds, failure of UMD for ℓ¹, ℓ∞, c₀ and infinite-dimensional L¹, and reflexivity. Garling's lower randomized bound for real ℓ¹, and its transfer to real L¹(ν), are missing.
- **Layer 6** is partial. It has Stein's inequality, K-convexity, the type and cotype of UMD spaces, Qiu's projection norms, the upper bound for the iterates, the type and cotype of their ℓʳ sum, and Stein constants with their β⁺ bound and the first-block lower bound. Multiplicativity of Stein constants over the iterates is missing, and so is the lower growth c(p,q)ᵏ ≤ βᵣ⁺ that follows from it.

## The frontier

- **Multiplicativity of Stein constants and the failure of UMD for Qiu's sum**: show that the Stein constant of the product family is at least the product of the two family constants, then iterate to get c(p,q)ᵏ ≤ βᵣ⁺ on the kth iterate. The [lexicographic filtration](https://taucetiproject.org/docs/TauCeti/Probability/Process/Filtration/Lexicographic.html#MeasureTheory.Filtration.lexicographic) and product lower bounds for [weighted tensor coordinates](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/TensorCoordinates.html#TauCeti.mul_norm_sum_le_integral_norm_sum_comp_eval) are in place, and the first block is done. This is the last input for a reflexive space that fails UMD.
- **Garling's estimate for ℓ¹**: the lower randomized bound for real ℓ¹ on general filtrations. Its transfer to every real L¹(ν) should then follow from finite representability of L¹(ν) in ℓ¹.
- **Randomized Haar estimates on the line for general functions**: the [finite-sum bounds](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/HaarBasis/Line/Randomized.html#TauCeti.UMD.RandomBound.le_sum_gridPiece) are in. What remains is passing to the limit, so that ‖f‖ₚ/β⁻ ≤ randomized norm ≤ β⁺‖f‖ₚ holds for every f in Lᵖ, as already done on [0,1).
