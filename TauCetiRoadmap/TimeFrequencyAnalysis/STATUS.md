<!--tauceti-status:v1 {"roadmap":"TimeFrequencyAnalysis","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Schwartz inclusion in S₀; S₀ synthesis, reconstruction and minimality (§5.3); continuous representatives and products, amalgam bounds, trace-class Weyl operators (§§5.4–5.6)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"9bb793532a841ae1877411e2e461d7930c7e855d766f1a77ada24b78453a927f","roadmap":"TimeFrequencyAnalysis","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: TimeFrequencyAnalysis

This file documents the status of the TimeFrequencyAnalysis roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–4 are done. They cover the L² short-time Fourier transform, ambiguity and Wigner distributions, Weyl quantization, and localization and concentration, now including the Weyl symbol of a localization operator. Layer 5, Feichtinger's algebra, has its norm, its change of window and its symmetries, but not synthesis, products, amalgam bounds or trace-class Weyl operators. Layers 6–9, which are new to the README, have not begun: the STFT image and phase retrieval, Hermite and Fock models, exact spectra, and spectral asymptotics.

### Named results

- **Mixed-window Moyal orthogonality** — the phase-space pairing of two short-time Fourier coefficients is the signal pairing times the window pairing (Gröchenig, Theorem 3.2.1); [`integral_inner_stft`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.integral_inner_stft).
- **The Hilbert–Schmidt Plancherel theorem for Weyl quantization** — Weyl quantization is a unitary from L² of phase space onto the Hilbert–Schmidt operators, so every Hilbert–Schmidt operator has a unique square-integrable symbol; [`weylUnitary`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Weyl/Basic.html#TauCeti.TimeFrequencyAnalysis.weylUnitary).
- **The Weyl symbol of localization** — for an integrable mask m and arbitrary L² windows, the trace-class localization operator is the Weyl quantization of m ⋆ W(h, g), which is more general than the Schwartz case the README asks for; [`weyl_localizationSymbol`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Localization/Weyl.html#TauCeti.TimeFrequencyAnalysis.weyl_localizationSymbol).
- **The trace defect of a concentration operator** — on a finite-volume region with a unit window, tr(T − T²) is both Σλ(1 − λ) and the STFT energy that leaks across the boundary. It bounds how many eigenvalues lie in [δ, 1 − δ]; [`concentration_defect`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/TraceDefect.html#TauCeti.TimeFrequencyAnalysis.concentration_defect).
- **Intrinsic membership in Feichtinger's algebra** — for nonzero f and g, V_g f is integrable exactly when both f and g lie in S₀, so f ∈ S₀ exactly when V_f f is integrable (Faulhuber, Lemma 8.19); [`integrable_stft_iff_mem_feichtingerSubmodule`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/ChangeOfWindow.html#TauCeti.TimeFrequencyAnalysis.integrable_stft_iff_mem_feichtingerSubmodule).

### Notable definitions and infrastructure

- **The analysis operator** [`analysis`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.analysis) — a bounded map into L² of phase space whose Hilbert adjoint is weak synthesis. Localization, concentration and the planned reproducing-kernel space of §6.1 are all built from it.
- **Weyl quantization** [`weyl`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Weyl/Basic.html#TauCeti.TimeFrequencyAnalysis.weyl), with the weak-formula predicate [`IsWeyl`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Weyl/Basic.html#TauCeti.TimeFrequencyAnalysis.IsWeyl) — the predicate determines the operator. The localization comparison was made through it, and the S₀-symbol comparison of §5.6 can be made the same way.
- **Feichtinger's algebra** [`FeichtingerAlgebra`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Feichtinger.html#TauCeti.TimeFrequencyAnalysis.FeichtingerAlgebra) — a Banach space isometric to a closed subspace of L¹ through the Gaussian coefficient. Time-frequency shifts act on it as strongly continuous isometries, and the Fourier transform is an [isometric automorphism](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Feichtinger/Invariance.html#TauCeti.TimeFrequencyAnalysis.FeichtingerAlgebra.fourierTransformₗᵢ).

### Roadmap coverage

**Layers 1–4 are done.** This includes the Schwartz versions of the three phase-space functions, the Schwartz kernel formula, Weyl covariance, all of localization and concentration, and now §4.2 for every integrable mask. **Layer 5 is partial.** §5.1 is done except that every Schwartz function lies in S₀; only the Gaussian is shown to. §5.2 is done. In §5.3, the shift, conjugation, parity and Fourier isometries are done, but bounded synthesis from L¹, reconstruction and density in S₀, and minimality are not. Searches for §§5.4–5.6 found nothing: continuous representatives, the two products, amalgam norms and trace-class Weyl operators. **Layers 6–9 are untouched.** The index has nothing for the reproducing kernel, mixed spectrograms or phase retrieval, Fock coordinates or Hermite coefficients, radial spectra, or leakage and accumulated spectrograms.

## The frontier

- **Counting eigenvalues by the trace defect (§§9.1–9.2)** — bound the superlevel counts against the volume by D / min(t, 1 − t), then show the leakage of the dilate RΩ divided by R^(2d) tends to zero. Only §§4.5–4.6 are needed, and they are done.
- **The reproducing kernel and mixed spectrograms (§§6.1–6.2)** — give the range of analysis its RKHS structure and kernel formula, and prove the symplectic Fourier transform of V_g f · conj(V_k h) is a product of ambiguity functions. Both need only Layers 1–2. Phase retrieval (§6.3) follows them.
- **Schwartz functions in S₀ and S₀ synthesis (§§5.1, 5.3)** — show every Schwartz signal has an integrable Gaussian coefficient, and build bounded synthesis from L¹ into S₀ with reconstruction, density of shifts and minimality. The isometries this needs are in place.
- **Continuous representatives, products, amalgam bounds and trace-class Weyl operators (§§5.4–5.6)** — these wait on the synthesis integral of §5.3.
- **Fock coordinates and Hermite coefficients (Layer 7)** — the [Bargmann transform](https://taucetiproject.org/docs/TauCeti/Analysis/HeisenbergModel/Fock/SegalBargmann.html#TauCeti.Fock.bargmannTransform) and [Hermite basis](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Hermite/Function/Fourier/HilbertBasis.html#TauCeti.twoPiHermiteHilbertBasis) suppliers exist. §7.1 also needs §6.1, and Layer 8 rests on §§7.2–7.3.
