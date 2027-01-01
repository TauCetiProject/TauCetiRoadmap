<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsSpheroidal","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: Helmholtz separation (prolate, oblate) and the bounded product solutions","state":"partial"},{"id":"Layer 2","remaining":"2.1: second Frobenius solution at ±1 and the bounded-solution characterisation, γ = 0 at ∞; 2.4: eigenvalue functions F_j","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"931ac01c746c824e8efd8a409378d3b7a4a61ea3c84a0ace05e9c2e8e5b8d93f","roadmap":"SpecialFunctionsSpheroidal","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: SpecialFunctionsSpheroidal

This file documents the status of the SpecialFunctionsSpheroidal roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The spheroidal coordinates of §1.1 are complete. Layer 2 now has the solutions everything later is built from: the factor equation, its power series at `0`, the solution regular at `1`, and normalised solutions at infinity. Its special forms are all proved too. Still missing are the Helmholtz separation (§1.2), the eigenvalue functions `F_j`, part of the singular-point analysis, and all of Layers 3–7.

### Named results

- **The power-series solutions of the factor equation** — the even and odd series `∑ g_k z^k` converge on the unit disc, are analytic jointly in `(λ, γ², z)`, solve the factor equation and have the initial values of their parity (DLMF 30.4.5), as [`factorSeries_spec`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/FactorSeries.html#TauCeti.factorSeries_spec).
- **The solution regular at `1`** — for all `(λ, γ²)`, the solution with `h(1) = 1` is analytic on `|z − 1| < 2`, jointly in the parameters ([`analyticOnNhd_factorRegular`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/RegularSolution.html#TauCeti.analyticOnNhd_factorRegular)). It is unique: every solution analytic at `1` is `g(1) h` ([`AnalyticAt.eventuallyEq_mul_factorRegular`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/RegularSolution.html#AnalyticAt.eventuallyEq_mul_factorRegular)).
- **Solutions at the irregular singularity** — for `γ ≠ 0` there are the two solutions normalised by their exponential behaviour along the real axis at `∞`, as [`exists_spheroidal_solution_tendsto_atTop`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/IrregularInfinity.html#TauCeti.exists_spheroidal_solution_tendsto_atTop).
- **The spherical Bessel limit** — as `γ → 0` with `ζ` fixed, the `ζ = γz` form 30.2.4 tends to `ζ² f″ + 2ζ f′ + (ζ² − λ) f`, as [`tendsto_spheroidal_zeta_form_sphericalBessel`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/SphericalBesselLimit.html#TauCeti.tendsto_spheroidal_zeta_form_sphericalBessel). This sits beside the Liouville, Mathieu and Legendre reductions ([`spheroidal_mathieu_form`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/EquationForms.html#TauCeti.spheroidal_mathieu_form)).
- **Prolate spheroidal coordinates** — the map is a bijection from `(1, ∞) × (−1, 1) × [0, 2π)` onto space minus the `z`-axis ([`prolateMap_bijOn`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Coordinates.html#TauCeti.prolateMap_bijOn)), and the focal-distance formulas `ξ = (r₊ + r₋)/(2c)`, `η = (r₋ − r₊)/(2c)` invert it ([`prolateMap_prolateMapInv`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/FocalCoordinates.html#TauCeti.prolateMap_prolateMapInv)).

### Notable definitions and infrastructure

- **The factor equation** — [`spheroidal_iff_factor`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Factor.html#TauCeti.spheroidal_iff_factor) makes `w = (1 − x²)^{m/2} g` an equivalence on the angular interval, and the divergence form [`spheroidal_factor_form`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Factor.html#TauCeti.spheroidal_factor_form) is the Sturm–Liouville shape that Abel's identity and the Green's-identity reality argument of §3.1 need.
- **Exponential normalisation at infinity** — [`exists_solution_tendsto_exp_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Liouville/Exponential.html#TauCeti.exists_solution_tendsto_exp_mul) gives, for `v″ = (k² + g) v` with integrable `g`, a solution with `exp(kx) v(x) → 1`. With the Liouville–Green theorem, it is the general tool the radial functions of Layer 6 will need at infinity.
- **The coordinate maps and their metric** — [`inner_fderiv_prolateMap`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Spheroidal/Metric.html#TauCeti.inner_fderiv_prolateMap) and its oblate counterpart give the scale factors 30.13.3–5 and 30.14.3–5, which the Laplacian computation of §1.2 starts from.

### Roadmap coverage

Layer 1 is partial. §1.1 is done for both systems: bijectivity, the metric, the prolate inverse through focal distances, and the coordinate surfaces as confocal spheroids and hyperboloids. The index has nothing for §1.2: neither separation and no bounded product solutions. Layer 2 is partial. §2.2 and §2.3 are done; the confluent Heun form belongs to SpecialFunctionsHeun. In §2.1 the solutions at `∞` for `γ ≠ 0` and the uniqueness of the regular solution at `1` are proved. The second Frobenius solution at `±1` is not: its `(1 − z)^{−m}` or logarithmic growth, the resulting characterisation of solutions bounded on `(−1, 1)`, and the case `γ = 0` at `∞`. In §2.4 the solution `h` is done, but the index has no eigenvalue functions `F_j`. Layers 3–7 are untouched: the index has no spectrum, eigenvalues, angular or radial functions, integral equations or time–band limiting operators for this roadmap.

## The frontier

- **The eigenvalue functions `F_j` (§2.4)**: both `factorSeries` and `h` now exist on discs that contain `z = 0`. What remains is the entire function `(1 − z²)^{m+1} 𝒲{factorSeries, h}` at `0`, its constancy by Abel's identity, and the criterion that it vanishes exactly when the series is entire. The "only if" direction also needs the second solution at `1` from §2.1.
- **The second solution at `±1` (§2.1)**: its unbounded behaviour, `(1 − z)^{−m}` for `m ≥ 1` and logarithmic for `m = 0`, and hence "bounded on `(−1, 1)` iff `(1 − x²)^{m/2} g` with `g` entire". This rests on AsymptoticExpansions §10.3.
- **The spectrum (§3.1)**: `spheroidalSpectrum` and `spheroidalEigenvalue_spec`, which gate all of Layers 3–7. Simplicity and parity follow from Abel's identity once `F_j` and §2.1 are in place. Existence goes through the Legendre basis and a compact resolvent.
- **Separation of the Helmholtz equation (§1.2)**: `helmholtz_prolate_separated` and `helmholtz_oblate_separated`, by the Laplacian in orthogonal coordinates from the metric already proved. The bounded product solutions also need §3.1 and §6.2.
