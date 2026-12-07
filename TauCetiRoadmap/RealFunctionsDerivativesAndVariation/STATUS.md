<!--tauceti-status:v1 {"roadmap":"RealFunctionsDerivativesAndVariation","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Dini's bounds for the lower right derivative and the infima, aemeasurable_dini for measurable f, the §1.2 continuity corollary","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Lebesgue–Hausdorff theorem, Baire's characterization, continuity sets of derivatives (§5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"bc8dac73b69428bde69adb2ba65b7e8e696a5d4ae806853ccf278c7f4d1bed29","roadmap":"RealFunctionsDerivativesAndVariation","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: RealFunctionsDerivativesAndVariation

This file documents the status of the RealFunctionsDerivativesAndVariation roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have begun. Layer 1 has the Dini derivatives, the differentiability criterion, Young's theorem and part of Dini's bounds. Layer 5 has the first Baire class, Baire's continuity theorem and the theorem that derivatives belong to it. Neither layer is finished, and Layers 2, 3, 4, 6 and 7 have not started.

### Named results

- **Young's countability theorem**: for an arbitrary `f : ℝ → ℝ`, the upper Dini derivative on one side is strictly below the lower one on the other side at only countably many points. Both cases are proved: [D⁺f < D₋f](https://taucetiproject.org/docs/TauCeti/Analysis/Real/DiniDeriv.html#TauCeti.Real.countable_setOf_upperRightDini_lt_lowerLeftDini) and [D⁻f < D₊f](https://taucetiproject.org/docs/TauCeti/Analysis/Real/DiniDeriv.html#TauCeti.Real.countable_setOf_upperLeftDini_lt_lowerRightDini).
- **Baire's continuity theorem**: a function of the first Baire class into a pseudometrizable space is continuous on a residual set ([`IsBaireOne.setOf_continuousAt_mem_residual`](https://taucetiproject.org/docs/TauCeti/Topology/Baire/BaireOne.html#TauCeti.IsBaireOne.setOf_continuousAt_mem_residual)). By this theorem the indicator of `ℚ` is [not of the first class](https://taucetiproject.org/docs/TauCeti/Topology/Baire/BaireOne.html#TauCeti.not_isBaireOne_indicator_rat).
- **Derivatives are of the first Baire class**: the derivative of a differentiable `f : 𝕜 → E` is the pointwise limit of continuous difference quotients ([`Differentiable.isBaireOne_deriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Deriv/BaireOne.html#Differentiable.isBaireOne_deriv)). It is therefore [continuous on a residual set](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Deriv/BaireOne.html#Differentiable.setOf_continuousAt_deriv_mem_residual). This is more general than the roadmap's `ℝ → ℝ` statement.
- **Differentiability through Dini derivatives**: `f` has derivative `d` at `x` exactly when all four Dini derivatives equal `d` (`hasDerivAt_iff_dini`). One-sided versions are also proved.
- **Dini's bound for the upper right derivative**: for a lower semicontinuous function, the supremum of `D⁺f` on `[a, b)` equals the supremum of secant slopes in `[a, b]` ([`iSup_upperRightDini_eq_iSup_slope`](https://taucetiproject.org/docs/TauCeti/Analysis/Real/DiniDeriv.html#TauCeti.Real.iSup_upperRightDini_eq_iSup_slope)). This is only one of the four bounds the headline asks for.

### Notable definitions and infrastructure

- **The four Dini derivatives** (`upperRightDini` and its siblings) take values in `EReal`, so infinite values are real values and not junk. Reflection identities for `-f` exchange upper and lower. The roadmap's proof routes use them to get infima and left-hand statements from right-hand ones. All four are known to be Borel measurable for continuous `f`.
- **The first Baire class** ([`IsBaireOne`](https://taucetiproject.org/docs/TauCeti/Topology/Baire/BaireOne.html#TauCeti.IsBaireOne)) is defined by sequential pointwise limits, with closure under composition with continuous maps. Layer 6 and the Baire-class part of Layer 7 build on this.
- **Countably many strict local extrema** follows from a general lemma: an asymmetric relation on a second-countable space [holds eventually near only countably many points](https://taucetiproject.org/docs/TauCeti/Topology/Bases.html#TauCeti.countable_setOf_eventually_nhdsNE_of_asymm). Young's theorem rests on it.

### Roadmap coverage

Layer 1 is partial. Done: the definitions, the differentiability criterion, Borel measurability for continuous functions, and both halves of Young's theorem. Missing: the rest of Dini's bounds theorem (the lower right derivative, the infima and the left-hand reflection), Lebesgue measurability for measurable functions, the continuity corollary of §1.2, and the one-sided-derivatives corollary of §1.3. Layer 5 is partial. Done: the definition, derivatives belonging to the class, Baire's continuity theorem, and both checks on indicators. Missing: the Lebesgue–Hausdorff and Baire characterizations of §5.2 and the continuity sets of derivatives of §5.3. Layers 2, 3, 4, 6 and 7 are untouched: none of their headlines has landed.

## The frontier

- **Dini's bounds theorem**: what remains is the supremum for the lower right derivative and the two infima. The roadmap's proof route gets the infima from the `-f` reflection, which is already proved, and a lemma placing a point with `D₊f` at least a given secant slope is also in place.
- **Rising sun lemma and monotonicity off a countable set**: Layer 2's §2.1–2.2 needs only Layer 1, so it can start now. The almost-everywhere criteria of §2.3 must wait for the image estimates of §3.1.
- **Lebesgue–Hausdorff theorem and Baire's characterization**: these finish §5.2 on top of `IsBaireOne`. After them, the necessity half of the continuity-sets theorem of §5.3 follows directly from what is already proved.
- **Measurability of Dini derivatives of measurable functions** (`aemeasurable_dini`): the continuous case is done. The general case follows Bruckner's proof and is the last measurability item in Layer 1.
- **Images of null sets (§3.1) and the Denjoy–Young–Saks theorem**: Layer 3 has not started. Its image estimates also unblock the Goldowski–Tonelli theorem and Layer 4's Banach–Zarecki theorem.
