<!--tauceti-status:v1 {"roadmap":"TimeFrequencyAnalysis","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c","ts":"2026-12-14T11:04:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"}],"readme_sha":"962d7d17e14122d0f7f9d8b54d3ca167d52f2474a436c85ed46afe3b8d37e79f","roadmap":"TimeFrequencyAnalysis","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c"}-->
# Status: TimeFrequencyAnalysis

This file documents the status of the TimeFrequencyAnalysis roadmap up until `36c3a6a` (2026-12-14T11:04:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the roadmap's only layer, is done. Tau Ceti now has the Euclidean L² short-time Fourier transform, from time-frequency shifts through mixed-window Moyal orthogonality to weak synthesis and reconstruction.

### Named results

- **Mixed-window Moyal orthogonality**: the phase-space integral of the conjugate of one coefficient against another equals the signal pairing times the window pairing (Gröchenig, Theorem 3.2.1); [`integral_inner_stft`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.integral_inner_stft).
- **STFT reconstruction**: synthesis with one window after analysis with another multiplies the signal by the window pairing, so analysis has a left inverse when that pairing is nonzero; [`adjoint_analysis_analysis`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.adjoint_analysis_analysis), [`inv_inner_smul_adjoint_analysis_analysis`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.inv_inner_smul_adjoint_analysis_analysis).
- **Covariance of the STFT**: shifting the signal shifts the coefficient on phase space, up to an explicit phase; [`stft_shift`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Basic.html#TauCeti.TimeFrequencyAnalysis.stft_shift).
- **The Fourier slice**: at each fixed position the coefficient is the negative-sign Fourier transform of the windowed product, which is integrable at every position; [`stft_eq_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Basic.html#TauCeti.TimeFrequencyAnalysis.stft_eq_fourier).
- **The isometry property**: analysis scales the signal norm by the window norm, so a unit window gives an isometry; [`norm_analysis`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.norm_analysis), [`isometry_analysis`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.isometry_analysis).

### Notable definitions and infrastructure

- **The time-frequency shift** [`shift`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Basic.html#TauCeti.TimeFrequencyAnalysis.shift): modulation after translation on complex L², taken from the polarized Schrödinger representation. It comes with its almost-everywhere formula, strong continuity and composition law, and it is what lets covariance and the Fourier slice be proved without restating the representation.
- **The continuous coefficient** [`stft`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Basic.html#TauCeti.TimeFrequencyAnalysis.stft): a genuine function on phase space, continuous and bounded by the product of the norms for arbitrary L² inputs. Ambiguity functions and localization operators can use it pointwise.
- **The analysis operator** [`analysis`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.analysis): a bounded linear map into L² of phase space, represented almost everywhere by the coefficient. Its Hilbert adjoint satisfies the weak synthesis formula [`inner_adjoint_analysis`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/STFT/Moyal.html#TauCeti.TimeFrequencyAnalysis.inner_adjoint_analysis).

### Roadmap coverage

Layer 1 is done in all four parts. §1.1 has the shifts, their representative formula, identity law, strong continuity and composition law. §1.2 has the continuous coefficient, its norm bound, the Fourier slice and covariance. §1.3 has square integrability on phase space, the bundled analysis map, mixed-window Moyal, the norm identity and isometry for unit windows. §1.4 has weak synthesis and reconstruction. Two small points remain. The index lists no separately named norm-preservation lemma for the shift, which the README expects to be inherited. The README's numerical checks, such as the indicator coefficient at (1, ¼), do not appear as declarations.

## The frontier

- **Norm preservation of the shift**: a named `norm_shift`, which should follow directly from `LinearMap.norm_polarizedSchroedingerLp_apply`.
- **The README's worked checks**: the composition example on ℝ, the indicator coefficient `2(1 − i)/π` and its centered form `2√2/π`, and the `t^(−1/3)` example showing why square integrability holds only for almost every shift.
- **Downstream use**: the README marks HeisenbergImprimitivity's Euclidean orthogonality as able to use the Moyal identity by comparing coefficients on Schwartz–Bruhat inputs. That work belongs to that roadmap. Lattices, frames, Wigner distributions and modulation spaces are outside this one.
