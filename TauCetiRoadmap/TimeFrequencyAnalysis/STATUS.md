<!--tauceti-status:v1 {"roadmap":"TimeFrequencyAnalysis","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"§4.2: the localization operator as the Weyl quantization of the mask convolved with a cross-Wigner distribution","state":"partial"},{"id":"Layer 5","remaining":"Schwartz inclusion in S₀ (§5.1); change of window (§5.2); synthesis, products, amalgam bounds and trace-class Weyl operators (§§5.3–5.6)","state":"partial"}],"readme_sha":"0f4bb298ffd1a1775521a1f01246f47d98aaefcef845cef38918cd75ccd63f13","roadmap":"TimeFrequencyAnalysis","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: TimeFrequencyAnalysis

This file documents the status of the TimeFrequencyAnalysis roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 3 are done: the L² short-time Fourier transform, ambiguity and Wigner distributions with symplectic Fourier duality, and Weyl quantization up to the Hilbert–Schmidt Plancherel theorem. Layer 4 is done except for the Weyl symbol of a localization operator (§4.2). Layer 5 has its foundation, Feichtinger's algebra as a Banach space with the Gaussian norm. The change of window, synthesis, products, sampling and trace-class Weyl operators have not begun.

### Named results

- **Mixed-window Moyal orthogonality** — the phase-space pairing of two short-time Fourier coefficients is the signal pairing times the window pairing (Gröchenig, Theorem 3.2.1); [`integral_inner_stft`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.integral_inner_stft).
- **Symplectic Fourier duality** — for arbitrary L² signal and window, the unitary symplectic Fourier transform takes the cross-Wigner distribution to the cross-ambiguity function. Wigner orthogonality follows from it; [`symplecticFourier_wignerL2`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Duality.html#TauCeti.TimeFrequencyAnalysis.symplecticFourier_wignerL2).
- **The Hilbert–Schmidt Plancherel theorem for Weyl quantization** — Weyl quantization is a unitary from L² of phase space onto the Hilbert–Schmidt operators, so every Hilbert–Schmidt operator has a unique square-integrable symbol; [`weylUnitary`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Weyl/Basic.html#TauCeti.TimeFrequencyAnalysis.weylUnitary), [`existsUnique_isWeyl`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Weyl/Basic.html#TauCeti.TimeFrequencyAnalysis.existsUnique_isWeyl).
- **The trace of a localization operator** — for an integrable mask the operator is trace class, and its trace is the window pairing times the integral of the mask (Luef–Skrettingland, Theorem 5.1 and Proposition 5.2); [`trace_localizationL1`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Localization/Trace.html#TauCeti.TimeFrequencyAnalysis.trace_localizationL1).
- **The trace defect of a concentration operator** — on a finite-volume region with a unit window, tr(T − T²) is both Σλ(1 − λ) and the STFT energy that leaks across the boundary. It bounds how many eigenvalues, counted with multiplicity, lie in [δ, 1 − δ]; [`concentration_defect`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/TraceDefect.html#TauCeti.TimeFrequencyAnalysis.concentration_defect), [`finite_and_ncard_le_re_trace_concentration_sub_sq_div`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/TraceDefect.html#TauCeti.TimeFrequencyAnalysis.finite_and_ncard_le_re_trace_concentration_sub_sq_div).

### Notable definitions and infrastructure

- **The analysis operator** [`analysis`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.analysis) — a bounded map into L² of phase space whose Hilbert adjoint is weak synthesis. Localization and concentration are compressions through it.
- **Weyl quantization** [`weyl`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Weyl/Basic.html#TauCeti.TimeFrequencyAnalysis.weyl), with the weak-formula predicate [`IsWeyl`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Weyl/Basic.html#TauCeti.TimeFrequencyAnalysis.IsWeyl) — the predicate determines the operator, which is how the remaining comparisons with localization (§4.2) and with S₀ symbols (§5.6) are meant to be made.
- **Feichtinger's algebra** [`FeichtingerAlgebra`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Feichtinger.html#TauCeti.TimeFrequencyAnalysis.FeichtingerAlgebra) — a complete normed space, isometric to a closed subspace of L¹ through the Gaussian coefficient and contractively included in L². Built on the [unit Gaussian window](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Gaussian.html#TauCeti.TimeFrequencyAnalysis.unitGaussian), whose norm, Fourier invariance and own coefficient are computed.

### Roadmap coverage

- **Layers 1, 2 and 3 are done.** This includes the Schwartz versions of the STFT, ambiguity and Wigner functions, the Schwartz kernel formula for Weyl operators, Weyl covariance under shifts, and the symbol-to-kernel unitary. The README's numerical checks are not stated as declarations.
- **Layer 4 is done except §4.2.** §§4.1 and 4.3–4.6 are in the index: bounded and integrable masks, the Berezin transform, concentration with eigenvalues in [0, 1] summing to the volume, and the trace-defect count. Nothing realises the formula expressing a localization operator as the Weyl quantization of the mask convolved with a Wigner function.
- **Layer 5 is partial.** §5.1 is done apart from the inclusion of every Schwartz function in S₀; only the Gaussian is shown to belong to it. Searches for change-of-window bounds, S₀ synthesis, continuous representatives, products, amalgam norms and trace-class Weyl operators found nothing.

## The frontier

- **The Weyl symbol of localization (§4.2)** — prove that the localization operator with a Schwartz mask and windows is the Weyl quantization of the mask convolved with W(h, g). Layers 2 and 3, including the translated rank-one formula, are now in place, so nothing blocks it.
- **Schwartz functions in S₀ (end of §5.1)** — show every Schwartz signal has integrable Gaussian coefficient. The [Schwartz STFT](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Schwartz.html#TauCeti.TimeFrequencyAnalysis.stftSchwartz) already gives a Schwartz coefficient on phase space.
- **Change of window and intrinsic membership (§5.2)** — prove the convolution inequality, the two window bounds, and that V_g f ∈ L¹ iff both inputs lie in S₀. This unlocks the rest of Layer 5.
- **Isometries, synthesis and minimality; continuous representatives and products (§§5.3–5.4)** — time-frequency shifts and Fourier invariance on S₀, bounded synthesis from L¹, and the two Banach-algebra products. These need §5.2.
- **Wiener amalgam bounds and trace-class Weyl operators (§§5.5–5.6)** — the amalgam bound with sampling, and the trace-class estimate with trace formula for symbols in S₀ of phase space. These need §§5.3–5.4. Weyl quantization itself is ready.
