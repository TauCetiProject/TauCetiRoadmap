<!--tauceti-status:v1 {"roadmap":"MellinBarnesIntegralsMeijerGAndFoxH","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the strip bound, the size on vertical lines (with verticalExponent) and Rule 2 for rays; §1.1 definitions are done","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"7d2854b9fdbb13512c53b39c11e058c3f8edb070ae082bba2b92e8a009f4a87f","roadmap":"MellinBarnesIntegralsMeijerGAndFoxH","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: MellinBarnesIntegralsMeijerGAndFoxH

This file documents the status of the MellinBarnesIntegralsMeijerGAndFoxH roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations of Layer 1 are in place: the Fox `H` parameters, the Gamma-product kernel, the constants `Δ`, `κ`, `ρ` and the two pole families (§1.1). The kernel estimates that make up the rest of Layer 1 have not landed. Nothing has begun on Layers 2–4: the Fox `H`-function itself, the Meijer `G`-function and harmonic sums.

### Notable definitions and infrastructure

- **Parameters and kernel** — [`FoxHParams`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/FoxH/Basic.html#TauCeti.FoxHParams) records the four groups of weighted parameters, and [`foxHKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/FoxH/Basic.html#TauCeti.FoxHParams.foxHKernel) is the ratio of Gamma products, with denominators written as entire reciprocal Gamma factors. The integrand [`foxHIntegrand`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/FoxH/Basic.html#TauCeti.FoxHParams.foxHIntegrand), `K(s) e^{−sw}`, is stated in the logarithmic variable, so no branch of `log z` enters. Every later layer is stated in terms of these objects, together with the constants [`delta`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/FoxH/Basic.html#TauCeti.FoxHParams.delta), [`kappa`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/FoxH/Basic.html#TauCeti.FoxHParams.kappa) and [`radius`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/FoxH/Basic.html#TauCeti.FoxHParams.radius).
- **The pole sets and admissible lines** — the left and right poles are characterised exactly, and the kernel is holomorphic off them. Their union is closed, with finitely many poles in each vertical strip ([`isClosed_poles`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/FoxH/Basic.html#TauCeti.FoxHParams.isClosed_poles)). Lines missing every pole are therefore dense ([`dense_setOf_lineAvoidsPoles`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/FoxH/Basic.html#TauCeti.FoxHParams.dense_setOf_lineAvoidsPoles)), which is the existence statement the roadmap's choice-based definition of `foxHLog` needs.
- **Separation** — [`separated_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/FoxH/Basic.html#TauCeti.FoxHParams.separated_iff) reduces disjointness of the two families to the non-vanishing of `α(b + k) + β(1 − a + j)`. The roadmap's condition for Barnes's second lemma is a special case of this.

### Roadmap coverage

Layer 1 is partial. §1.1 is done: every definition it names is in the tree, along with the facts about poles and separation that its checks depend on. The analytic content of §§1.2–1.3 is absent: the strip bound `exists_norm_foxHKernel_le`, the exact size on vertical lines `tendsto_norm_foxHKernel_vertical` with its `verticalExponent`, and Rule 2, `integrableOn_foxHIntegrand_ray`. Layers 2, 3 and 4 are untouched. A search of the tree finds none of their targets: `foxHContour`, `foxHLog`, `append`, the Mellin transform and convolution theorems, `MeijerGParams` and `meijerGLog`, Barnes's second lemma, or the Euler–Maclaurin form of harmonic sums. Several of the roadmap's suppliers are present in Tau Ceti, including Barnes's first lemma, Stirling on vertical strips, the Mellin line shift with residues and the growth of `(s − 1)ζ(s)`.

## The frontier

- **The strip bound (§1.2)** — `‖K(s)‖ ≤ C(1 + |Im s|)^K e^{−πΔ|Im s|/2}` on strips away from the poles. The Gamma estimate it multiplies out is in the tree as [`exists_norm_Gamma_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Stirling/Vertical.html#TauCeti.exists_norm_Gamma_le). What remains is the lower bound for the reciprocal factors and the bookkeeping over the four groups.
- **The size on vertical lines (§1.2)** — define `verticalExponent` and prove the limits `C_±`, using the explicit vertical Stirling formula [`abs_log_norm_Gamma_vertical_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Stirling/Vertical.html#TauCeti.abs_log_norm_Gamma_vertical_sub_le) factor by factor.
- **Rule 2 for rays to the left (§1.3)** — integrability of `K(s) e^{−sw}` along `x + ηi`, `x → −∞`, when `κ > 0`, or `κ = 0` and `Re w < log ρ`. This needs Stirling on sectors after the reflection formula.
- **The Fox `H`-function (§2.1)** — `foxHContour` and `foxHLog`, with contour independence and holomorphy. The admissible lines it chooses from already exist, but the theorems wait on the strip bound.
- **Barnes's second lemma (§3.5)** — stated through `barnesSecondParams`. Its pole-separation condition is already covered by [`separated_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/FoxH/Basic.html#TauCeti.FoxHParams.separated_iff), but the lemma itself needs §2.1.
