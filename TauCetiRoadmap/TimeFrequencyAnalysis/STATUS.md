<!--tauceti-status:v1 {"roadmap":"TimeFrequencyAnalysis","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.2 Weyl symbol of localization (needs Layers 2–3); §4.5 concentration on finite-volume regions; §4.6 trace defect and transition-eigenvalue count","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"0f4bb298ffd1a1775521a1f01246f47d98aaefcef845cef38918cd75ccd63f13","roadmap":"TimeFrequencyAnalysis","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: TimeFrequencyAnalysis

This file documents the status of the TimeFrequencyAnalysis roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the Euclidean L² short-time Fourier transform, is done. Layer 4, on localization operators, is about half done: bounded and integrable masks, trace-class membership with its trace formula, and the Berezin transform are all in place. The Weyl-symbol link and the concentration theory for finite-volume regions are still missing. Layer 2 (ambiguity and Wigner distributions), Layer 3 (Weyl quantization) and Layer 5 (Feichtinger's algebra) have not begun.

### Named results

- **Mixed-window Moyal orthogonality**: the phase-space pairing of two coefficients equals the signal pairing times the window pairing (Gröchenig, Theorem 3.2.1); [`integral_inner_stft`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.integral_inner_stft).
- **STFT reconstruction**: synthesis with one window after analysis with another multiplies the signal by the window pairing, so analysis can be inverted whenever that pairing is nonzero; [`adjoint_analysis_analysis`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.adjoint_analysis_analysis).
- **Irreducibility of the shifts**: every bounded operator on L² that commutes with all time-frequency shifts is a scalar; [`eq_smul_one_of_commute_shift`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.eq_smul_one_of_commute_shift).
- **The trace of a localization operator**: for an integrable mask the operator is trace class, its trace norm is at most ‖m‖₁‖g‖‖h‖, and its trace is the window pairing times the integral of the mask (Luef–Skrettingland, Theorem 5.1 and Proposition 5.2); [`trace_localizationL1`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Localization/Trace.html#TauCeti.TimeFrequencyAnalysis.trace_localizationL1), [`norm_localizationL1_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Localization/Trace.html#TauCeti.TimeFrequencyAnalysis.norm_localizationL1_le).
- **The Berezin transform of a localization operator**: for bounded or integrable masks, it is the mask convolved with a reflected kernel made from two coefficients, and the convolution converges absolutely at every point; [`berezin_localization`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Berezin.html#TauCeti.TimeFrequencyAnalysis.berezin_localization).

### Notable definitions and infrastructure

- **The analysis operator** [`analysis`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.analysis), built on the continuous coefficient [`stft`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Basic.html#TauCeti.TimeFrequencyAnalysis.stft): a bounded map into L² of phase space whose Hilbert adjoint is weak synthesis. Every later operator in the roadmap is a compression through it.
- **Bounded-mask localization** [`localization`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Localization/Basic.html#TauCeti.TimeFrequencyAnalysis.localization), with the weak-formula predicate [`IsLocalization`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Localization/Basic.html#TauCeti.TimeFrequencyAnalysis.IsLocalization). The predicate determines the operator uniquely, so the L∞ and L¹ constructions and the Berezin formula can be compared through it. Its norm bound, adjoint and positivity for equal windows are proved.
- **The trace-class rank-one operator** [`traceClassRankOne`](https://taucetiproject.org/docs/TauCeti/Analysis/OperatorIdeal/Family/TraceClass/RankOne.html#TauCeti.traceClassRankOne): its trace norm is the product of the two vector norms. This makes it possible to integrate rank-one operators along the shift orbit in trace norm, which [`localizationL1`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Localization/Trace.html#TauCeti.TimeFrequencyAnalysis.localizationL1) does.

### Roadmap coverage

- **Layer 1 is done.** The index still has no separately named norm-preservation lemma for the shift. The README's numerical checks are not stated as declarations.
- **Layer 4 is partial.**
  - Done: §4.1 (mixed windows and bounded masks), §4.3 (integrable masks, the rank-one integral and the trace) and §4.4 (the Berezin transform).
  - Not done: §4.2, the Weyl symbol of a localization operator. §§4.5–4.6, concentration on finite-volume regions and the trace-defect count. Searching the index turned up nothing for them.
- **Layers 2, 3 and 5 are untouched.** The index has no ambiguity function, cross-Wigner distribution, symplectic Fourier transform, Weyl correspondence, unit Gaussian window or Feichtinger norm in this area. Its "Wigner" entries belong to Wigner's theorem on symmetries and to random matrices.

## The frontier

- **Concentration on finite-volume regions (§4.5)**: for the indicator mask of a region with a single unit window, prove 0 ≤ T ≤ I, trace equal to the volume, and an eigenbasis with eigenvalues in [0, 1] that sum to the volume. Positivity, the L¹ trace formula, [`Lp.multiplicationOperator_linftyIndicator`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Multiplication/Basic.html#MeasureTheory.Lp.multiplicationOperator_linftyIndicator) and the [compact self-adjoint eigenbasis](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Spectrum.html#ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector) are all in the index.
- **The trace defect (§4.6)**: prove that tr(T − T²) equals the double integral of the squared coefficient across the boundary of the region, and bound the number of eigenvalues in [δ, 1 − δ]. This needs §4.5 first.
- **Ambiguity and Wigner distributions (Layer 2)**: the centered shifts, the cross-ambiguity and cross-Wigner functions, Schwartz regularity, the symplectic Fourier transform and Wigner orthogonality. The suppliers [`LinearMap.schroedingerLp`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Lp.html#LinearMap.schroedingerLp) and its comparison with the polarized action are already in the index. Layer 3, §4.2 and Layer 5 all depend on this layer.
- **Weyl quantization (Layer 3) and the Weyl symbol of localization (§4.2)**: the weak Weyl correspondence, rank-one operators as quantized Wigner functions, and the Hilbert–Schmidt Plancherel theorem. These are blocked on Layer 2.
- **Feichtinger's algebra (Layer 5)**: start with the unit Gaussian window and the S₀ norm. The Gaussian's L² norm formula [`norm_toLp_gaussian_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/SchwartzSpace/Gaussian.html#TauCeti.norm_toLp_gaussian_sq) is available. The trace-class Weyl operators of §5.6 also need Layer 3.
