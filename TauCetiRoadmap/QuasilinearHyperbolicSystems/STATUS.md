<!--tauceti-status:v1 {"roadmap":"QuasilinearHyperbolicSystems","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3","ts":"2026-12-17T14:40:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Kato's linearized problems and extensions (§1.1), kato_quasilinear (§1.2), and the data-to-solution statements (§1.3)","state":"untouched"},{"id":"Layer 2","remaining":"matrix-field products, commutators and Hˢ paraproducts (§2.1); composition for states in an open set (§2.2); J_ε commuting with ∂ⱼ, Λ^s and self-adjoint (§2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"6a25086ef4b6824c52232c64ee85b93650ba561ad839e3c2e5325ae309acc414","roadmap":"QuasilinearHyperbolicSystems","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3"}-->
# Status: QuasilinearHyperbolicSystems

This file documents the status of the QuasilinearHyperbolicSystems roadmap up until `56ba3b7` (2026-12-17T14:40:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is just starting. The Bona–Smith mollifier bounds of Layer 2 (§2.3) are proved at every real order. The rest of Layer 2 is only partly there: the matrix-field product and commutator estimates (§2.1) and the composition estimate for states in an open set (§2.2) are still missing. Kato's quasilinear theorem (Layer 1) has not begun, and neither has any of the hyperbolic theory in Layers 3–10.

### Named results

- **The Bona–Smith smoothing bound** — the mollifier `J_ε` with symbol `θ(εξ)` gains `j` derivatives at cost `ε^{−j}`, so `‖J_εu‖_{s+j} ≤ Cε^{−j}‖u‖_s` for every real `s` and `j ≥ 0` ([`norm_mollifierCLM_apply_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/Mollifier.html#BesselPotentialSpace.norm_mollifierCLM_apply_le)).
- **The Bona–Smith approximation bound** — if `θ = 1` on a ball of radius `c`, then `‖J_εu − u‖_{s−j} ≤ D(ε/c)^j‖u‖_s` ([`norm_mollifierCLM_sub_inclusion_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/Mollifier.html#BesselPotentialSpace.norm_mollifierCLM_sub_inclusion_le)).
- **The little-o Bona–Smith bounds, uniform on compact sets** — `ε^j‖J_εu‖_{s+j} → 0` and `ε^{−j}‖J_εu − u‖_{s−j} → 0`, uniformly for `u` in a compact subset of `Hˢ`. This uniformity is what the Bona–Smith proof of continuous dependence needs ([`tendstoUniformlyOn_rpow_mul_norm_mollifierCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/Mollifier.html#BesselPotentialSpace.tendstoUniformlyOn_rpow_mul_norm_mollifierCLM), [`tendstoUniformlyOn_rpow_neg_mul_norm_mollifierCLM_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/Mollifier.html#BesselPotentialSpace.tendstoUniformlyOn_rpow_neg_mul_norm_mollifierCLM_sub)).

### Notable definitions and infrastructure

- **The mollifier between Bessel potential spaces** — `J_ε` is a continuous linear map from `Hˢ` to `Hʳ` for any pair of real orders, and on tempered distributions it is the Fourier multiplier with symbol `θ(ε·)`. Because of this, smoothing, approximation and regularity statements can move between orders without re-proving anything ([`mollifierCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/Mollifier.html#BesselPotentialSpace.mollifierCLM)).
- **Uniform convergence on compact sets from strong convergence** — operators that are eventually bounded and tend to zero pointwise do so uniformly on compact sets. This general lemma turns pointwise little-o bounds into uniform ones ([`tendstoUniformlyOn_norm_apply_of_isCompact`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Compact/StrongConvergence.html#ContinuousLinearMap.tendstoUniformlyOn_norm_apply_of_isCompact)).

### Roadmap coverage

**Layer 2 is partial.**

- **§2.3** is done except for one bullet. The smoothing, approximation and little-o bounds have landed. The uniform bound on `Hˢ` and the convergence `J_εu → u` come from Tau Ceti's [Friedrichs mollifier theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/Friedrichs.html#TemperedDistribution.exists_besselPotential_fourierMultiplierCLM_eq_and_norm_le_and_tendsto), as the roadmap intends. A search of the index found nothing stating that `J_ε` commutes with `∂ⱼ` and `Λ^s` or is self-adjoint on `L²`.
- **§2.1** is not in the roadmap's form. Tau Ceti has Bony paraproducts on Besov spaces, including a [commutator of a Bessel potential with a paraproduct](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/BesovSpace/Paraproduct/Commutator.html#TauCeti.BesovSpace.exists_toDistr_eq_besselPotential_paraproductLpCLM_sub_and_norm_le). The search found no `Hˢ` estimates for matrix fields `Ā + Ã`.
- **§2.2:** no composition estimate for states in an open set was found.

**Layers 1 and 3–10 are untouched.** The search found none of the stated targets: Kato's theorem, local well-posedness in `Hˢ`, non-uniform continuity of the data-to-solution map, the incompressible limit, the Euler equations at real order, Sideris' blow-up theorem, Hughes–Kato–Marsden, the wave and elastodynamic applications, or relativistic Euler. Tau Ceti's `QuasilinearSystem` class with its symbols and dominating cones, which Layer 3 starts from, is already in place.

## The frontier

- **The structure of the mollifier (§2.3).** What remains is to prove that `J_ε` commutes with `∂ⱼ` and `Λ^s` and is self-adjoint on `L²`. These are Fourier-multiplier identities, and `mollifierCLM` should give them directly.
- **Products and commutators of matrix fields (§2.1).** Next is to state the tame product and Kato–Ponce commutator for `A = Ā + Ã`, entrywise from the existing scalar estimates ([`exists_norm_toBesselPotentialSpace_smul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/TameProduct.html#TemperedDistribution.exists_norm_toBesselPotentialSpace_smul_le), [`exists_besselPotential_smul_eq_and_norm_sub_smul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/BesselPotential/KatoPonce.html#TemperedDistribution.exists_besselPotential_smul_eq_and_norm_sub_smul_le)). The paraproduct bullets on `Hˢ`, and the commutators with coefficients one order smoother, are a larger own-route project on top of the Besov paraproducts.
- **Composition for states in an open set (§2.2).** This needs the cutoff reduction to GeometricWaveEquations §3.4, with the dependence of the constants on `‖Φ‖_{C^M}` tracked.
- **Kato's quasilinear theorem (Layer 1).** This rests on the stable and evolution families of LinearHyperbolicCauchyProblems Layer 12 and on the two extensions of §1.1. Nothing toward it is in the index yet.
- **The linearized energy estimate (§3.1).** This is the first step of Layer 3 and needs §2.1's commutator bounds.
