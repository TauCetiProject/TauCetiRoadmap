# Progress log: FourierTransformPositivityInversionAndClassicalPairs

An append-only record of what landed on the FourierTransformPositivityInversionAndClassicalPairs roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"aba02169ab45a5d0368deb69ed70d0c64789e24f","prs":[61299,"forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#16612"],"roadmap":"FourierTransformPositivityInversionAndClassicalPairs","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
## FourierTransformPositivityInversionAndClassicalPairs: 2026-12-18 to 2026-12-19 (`aba0216` to `9c8134d`)

The roadmap's first window closes its compact-support section. An integrable function and its Fourier transform cannot both have compact support unless the function vanishes almost everywhere ([`ae_eq_zero_of_hasCompactSupport_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/CompactSupport.html#TauCeti.ae_eq_zero_of_hasCompactSupport_fourier)), on any space of positive dimension. It follows from a stronger statement: if the transform of a compactly supported integrable function vanishes near a single point, the function is zero ([`Integrable.ae_eq_zero_of_fourier_eventuallyEq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/CompactSupport.html#MeasureTheory.Integrable.ae_eq_zero_of_fourier_eventuallyEq_zero)). Behind both is the entire extension of the transform: on `ℝⁿ` it is the restriction of an entire function on `ℂⁿ` ([`exists_differentiable_fourier_of_hasCompactSupport`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/CompactSupport.html#TauCeti.exists_differentiable_fourier_of_hasCompactSupport)). The extension is proved more generally, as a function on the complex-valued real-linear functionals of `V`, from a reusable lemma on differentiating exponential integrals under the integral sign (TauCeti#61299).

The other contribution packages the transform on `L¹` as a bounded operator [`fourierL1ToC0`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZeroAtInfty.html#TauCeti.fourierL1ToC0) into the continuous functions vanishing at infinity. It agrees with Mathlib's operator into bounded continuous functions and has [norm exactly one](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZeroAtInfty.html#TauCeti.norm_fourierL1ToC0) when the target is nontrivial. It also records that `𝓕 f` and `𝓕⁻ f` are uniformly continuous for every `f`, which completes section 1.1.

Nothing has yet landed on the integrability of nonnegative transforms, the classical pairs, the `L²` truncations, Heisenberg's inequality or periodization under decay.
