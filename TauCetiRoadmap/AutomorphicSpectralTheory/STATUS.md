<!--tauceti-status:v1 {"roadmap":"AutomorphicSpectralTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Whittaker W and its asymptotics, Bessel and Legendre functions, direct integrals, spectral realizations, vector-valued analysis, cycle covers","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"aebacbe1bb96e7881d23d292819b92962ef1d23d890a32684239645e22ff3d63","roadmap":"AutomorphicSpectralTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: AutomorphicSpectralTheory

This file documents the status of the AutomorphicSpectralTheory roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 work is on record so far. There, the Herglotz representation (§0.5) and the Hilbert–Schmidt kernel and trace sections (§§0.8–0.10) are proved. The Whittaker function `M` is defined, with its integral, differential equation and behaviour near zero, but its companion `W` is not. The supplied material does not establish anything for Layers 1–7: induction, Eisenstein series, truncation, spectral completeness, Franke's theorem, the trace formulas and `GLₙ` transfer.

### Named results

- **The Herglotz representation theorem** — a holomorphic function on the upper half-plane with nonnegative imaginary part is uniquely `a + bz + ∫ ((t − z)⁻¹ − t/(1 + t²)) dν(t)`, with `a = Re F(i)`, `b ≥ 0` and `ν` of finite weighted mass ([`existsUnique_eq_subtractedResolventKernel_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Herglotz/Basic.html#TauCeti.existsUnique_eq_subtractedResolventKernel_add)).
- **Spectral measures from resolvent matrix elements** — for a self-adjoint operator, the Herglotz measures of `⟪v, (A − z)⁻¹ v⟫` determine every matrix element of the spectral projections by polarization ([`inner_spectralPVM_proj_eq_of_eq_subtractedResolventKernel_add`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/ProjValMeasure/Herglotz.html#IsSelfAdjoint.inner_spectralPVM_proj_eq_of_eq_subtractedResolventKernel_add)).
- **The Hilbert–Schmidt norm of a kernel operator** — the integral operator of `K ∈ L²(μ ⊗ ν)` has Hilbert–Schmidt norm `‖K‖₂` ([`hilbertSchmidtNorm_integralOperatorL2`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/HilbertSchmidt.html#TauCeti.hilbertSchmidtNorm_integralOperatorL2)).
- **The diagonal trace formula** — for `L²` kernels, `tr(T_{K₁}T_{K₂}) = ∫ K₁(x,y) K₂(y,x)`, which becomes an integral over the diagonal once representatives are fixed ([`trace_integralOperatorL2_comp_eq_integral_diag`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/Trace.html#TauCeti.trace_integralOperatorL2_comp_eq_integral_diag)).
- **Whittaker's equation** — `M_{κ,μ}` satisfies `w'' + (−1/4 + κ/z + (1/4 − μ²)/z²) w = 0` on the slit plane, for all complex parameters ([`whittakerM_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/M.html#Complex.whittakerM_ode)).

### Notable definitions and infrastructure

- **The subtracted resolvent kernel** ([`subtractedResolventKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Pick/Herglotz/Basic.html#TauCeti.subtractedResolventKernel)) fixes the roadmap's resolvent sign convention. The density change `dν = (1 + t²) dρ` links it to the existing Nevanlinna representation.
- **The `L²` integral operator** ([`integralOperatorL2`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Operator/Integral/L2.html#TauCeti.integralOperatorL2)) has an adjoint given by the conjugate-transpose kernel and lies in the Hilbert–Schmidt ideal. These properties give the trace-class products that the trace distributions in Layer 6 will need.
- **The Whittaker function `M`** ([`whittakerM`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Whittaker/M.html#Complex.whittakerM)) is defined through Olver's regularized Kummer function, so it is entire in `z` once the power is removed. Kummer's equation and Kummer's integral were proved to support it.

### Roadmap coverage

Layer 0 is partial. Sections 0.5, 0.8 and 0.10 are proved, and so are the examples of §0.9: `diag(1/(n+1))` is Hilbert–Schmidt but not trace class, and a projection of rank `r` has trace and trace norm `r`. Sections 0.26 and 0.28 are done for `M` only. Nothing here establishes the direct-integral sections (§§0.1–0.4), the spectral realizations (§§0.6–0.7) or the vector-valued analysis (§§0.11–0.18). The same holds for the function-field cycle covers (§§0.19–0.24), the Bessel and Legendre functions (§§0.25, 0.35–0.39) and the representation-theoretic foundations (§§0.46–0.51). Layers 1–7 cannot be assessed from the supplied material, and no work toward them is on record.

## The frontier

- **The Whittaker function `W` (§§0.26, 0.28)** — define `W` by its tail integral and continue it. Then prove its decaying normalization `y^μ e^{−y/2}`, the symmetry `W_{μ,−ν} = W_{μ,ν}` and its differential equation. The large-argument asymptotics of `M` also remain.
- **The Whittaker–Bessel comparison (§0.27)** — express `I_ν` through `M_{0,ν}` and `K_ν` through `W_{0,ν}`. This needs `W` and the Bessel section §0.25.
- **Self-adjoint spectral realizations (§0.6)** — the Herglotz input of §0.5 is now available. The section still waits on the generic domain theorem from OperatorTheory/UnboundedOperators (UO-A01–UO-A02) and on the spectral-representation adapter §0.7.
- **Measurable Hilbert fields and direct integrals (§§0.1–0.4)** — the spectral representations of §0.7, and through them the spectral map of Layer 4, are built on these sections. Nothing on record establishes them.
- **Normalized induction and convergent Eisenstein series (Layer 1)** — this is the entry point of the main branch. It consumes the cuspidal Eisenstein family of AutomorphicFormsOnReductiveGroups.
