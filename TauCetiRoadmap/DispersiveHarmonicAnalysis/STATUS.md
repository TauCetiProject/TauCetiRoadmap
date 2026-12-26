<!--tauceti-status:v1 {"roadmap":"DispersiveHarmonicAnalysis","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Grafakos–Oh decay of D^s f (§1.1); converse H^{s,p} membership and homogeneous D^s characterization (§1.2); lower Bernstein bounds (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Kato–Ponce at general Hölder exponents and r \u003c 1, the D^s form and its converse; the Lᵖ commutator estimate; §3.3","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"decay of the sphere's Fourier transform (§5.2) and the Kenig–Ponce–Vega bound for admissible one-dimensional phases (§5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the rest of §8.1, the smoothing identity for general U_φ (§8.3), dispersive and Strichartz estimates (§8.2), maximal estimates (§8.4)","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"the full t^{-j} expansion of §10.1; real-phase stationary phase (§10.2); curved-hypersurface decay and Stein–Tomas (§10.3–§10.4)","state":"partial"}],"readme_sha":"7d0fec910a4cb191cbd6a2adcd30eb4d9b6025a106c9dda2a561fd2085226527","roadmap":"DispersiveHarmonicAnalysis","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: DispersiveHarmonicAnalysis

This file documents the status of the DispersiveHarmonicAnalysis roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Van der Corput's lemma (§5.1), the Airy case of Kato's smoothing identity (§8.3) and the quadratic-phase identity of §10.1 are done. §1.1 is done except for the Grafakos–Oh decay. Layers 1, 3, 5, 8 and 10 are partial. A search of the tree finds nothing for Layers 2, 4, 6, 7 and 9.

### Named results

- **Van der Corput's lemma**: if the `k`-th derivative of the phase is at least `μ` in absolute value on `[a, b]`, then `∫_a^b e^{itφ}` is at most a constant times `(|t|μ)^{−1/k}`, [at every order `k ≥ 2`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/VanDerCorput.html#TauCeti.norm_integral_cexp_le_of_le_abs_iteratedDerivWithin), for `k = 1`, and with an amplitude.
- **Kato's smoothing identity for the Airy group**: [`∫_ℝ |∂ₓ e^{−t∂ₓ³} f(x)|² dt = ‖f‖₂²/3`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/AiryGroup/KatoSmoothing.html#SchwartzMap.lintegral_eNorm_deriv_rieszAiry_sq) at every `x`, for Schwartz `f`.
- **Fresnel integrals with a quadratic phase**: for an invertible self-adjoint `Q` and a Schwartz amplitude, [`∫ e^{it⟨Qx, x⟩/2} a`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/StationaryPhase/Fresnel.html#IsSelfAdjoint.integral_cexp_inner_mul_eq) equals `(2π/t)^{d/2}|det Q|^{−1/2}e^{iπ sgn Q/4}` times a Fourier-side integral of `â`. Its [leading term](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/StationaryPhase/Fresnel.html#IsSelfAdjoint.norm_integral_cexp_inner_mul_sub_le) is correct up to `O(t^{−d/2−1})`.
- **The Kato–Ponce inequality, endpoint form**: for `s > 0` and `1 < p < ∞`, [`‖J^s(fg)‖_p ≲ ‖f‖_∞‖J^s g‖_p + ‖J^s f‖_p‖g‖_∞`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/FractionalLeibniz.html#TauCeti.exists_eLpNorm_fourierMultiplierCLM_smulLeftCLM_le). No earlier report recorded it.
- **The `L²` theory of the Riesz derivative**: Plancherel and the composition law [`D^s D^t = D^{s+t}`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#MeasureTheory.Lp.IsRieszDerivOf.comp). For `s ≥ 0`, the domain of `D^s` is [exactly `H^{s,2}`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#MeasureTheory.Lp.exists_isRieszDerivOf_iff_memSobolev), with [`‖D^s h‖₂ ≤ (2π)^s‖J^s h‖₂`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#MeasureTheory.Lp.IsRieszDerivOf.eNorm_le_of_besselPotential_eq).

### Notable definitions and infrastructure

- **The Bessel derivative on Schwartz functions**, [`besselDeriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/BesselDeriv.html#SchwartzMap.besselDeriv), is Mathlib's Bessel potential at a real order. It carries the algebra of §1.1, the `J^s` side in which the Leibniz and chain rules are stated.
- **The `L²` Riesz derivative** [`IsRieszDerivOf`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#MeasureTheory.Lp.IsRieszDerivOf) is the relation `ĝ = (2π|ξ|)^s f̂` almost everywhere.
- **Plancherel after a substitution in frequency**: [`∫ |∫ 𝐞(tΨ(ξ)) g(ξ) dξ|² dt = ∫ |g|²/|Ψ′|`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LpSpace/Substitution.html#TauCeti.lintegral_eNorm_integral_fourierChar_mul_smul_sq) for injective `Ψ`, the engine of the smoothing identities of §8.3.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 is done, except for the Grafakos–Oh decay of `D^s f` at orders that are not even integers. §1.2 has the two-sided Littlewood–Paley estimate for `‖J^s f‖_p`. Not found: the converse membership in `H^{s,p}`, the homogeneous characterization of `D^s`, Strichartz's square function and `‖J^s f‖_p ≈ ‖f‖_p + ‖D^s f‖_p`. §1.3 has an `Lᵖ` bound for a single block, but not the lower Bernstein bounds.
- **Layer 3 is partial.** §3.1 has the `L^∞`-endpoint form above. §3.2 has [the commutator estimate](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/KatoPonce.html#TemperedDistribution.exists_besselPotential_smul_eq_and_norm_sub_smul_le) on `L²` with a Lipschitz `f`. Not found: general Hölder exponents, `r < 1`, the `D^s` version, the Grafakos–Oh converse, the `Lᵖ` commutator and §3.3.
- **Layer 5 is partial.** §5.1 is done. The sphere's Fourier transform is expressed through the zonal Bessel function, but its decay is not proved. §5.3 has not begun.
- **Layer 8 is partial.** In §8.3, Kato's identity holds for Airy, but the general identity for `U_φ` has not been stated. §8.1 has only `D^σ e^{−t∂ₓ³}` and its derivative. §8.2 and §8.4 were not found.
- **Layer 10 is partial.** §10.1 has the identity and its first-order term, but not the expansion to every order. §10.2–§10.4 were not found.
- **Layers 2, 4, 6, 7 and 9 are untouched.**

## The frontier

- **The rest of §8.1 and §8.3.** Prove that the Airy group preserves `𝓢(ℝ)`, solves `∂ₜu + ∂ₓ³u = 0` and scales as `W(λ³t)`. State the smoothing identity for a monotone `U_φ`, and the bound with `m` intervals for an admissible phase; the substitution form of Plancherel should give it directly.
- **The full quadratic-phase expansion (§10.1), then stationary phase (§10.2).** Next is the sum `Σ_{j<N}(j!)^{−1}(i/2t)^j(Δ_Q^j a)(0)` with its remainder. Then real-phase stationary phase, through Tau Ceti's local Morse lemma and non-stationary phase.
- **The Grafakos–Oh decay (§1.1).** This is the bound `|D^s f(x)| ≲ (1 + |x|)^{−d−s}` and its lower bound for nonnegative `f`, at orders that are not even integers. It is the last open item of §1.1.
- **Admissible dispersive phases (§5.3).** This is the Kenig–Ponce–Vega bound `c_φ(1 + |β|)|t|^{−1/2}`. It gates the dispersive and Strichartz estimates (§8.2) and the Airy maximal estimate (§8.4).
- **The Coifman–Meyer theorem (§2.2).** It is needed for Kato–Ponce at general Hölder exponents and for the fractional chain rules. Its prerequisites, bilinear Calderón–Zygmund theory and bilinear interpolation (§2.1), are not in the tree.
