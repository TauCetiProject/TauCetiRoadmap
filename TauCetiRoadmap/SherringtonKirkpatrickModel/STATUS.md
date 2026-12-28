<!--tauceti-status:v1 {"roadmap":"SherringtonKirkpatrickModel","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1: replica average and overlap-array law; 1.2 integration by parts, 1.3 interpolation, 1.4 concentration, 1.5 superadditivity","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"bb01be27e072c0ab316b8005ab922baddc8a191a3ebcf5c98d128937f3325ce9","roadmap":"SherringtonKirkpatrickModel","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: SherringtonKirkpatrickModel

This file documents the status of the SherringtonKirkpatrickModel roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first step of Layer 1 has begun. The mixed `p`-spin model now has a definition: its covariance function, the Gaussian disorder, the Gibbs law and the free energy. No theorem about the free energy has been proved, and Layers 2 to 8 have not begun.

### Named results

- **Existence of the energy field** — for every mixture, the matrix `N ξ(R(x, y))` indexed by configurations is positive semidefinite, so the centred Gaussian Hamiltonian exists ([`posSemidef_energyCovariance`](https://taucetiproject.org/docs/TauCeti/Probability/SherringtonKirkpatrick/Basic.html#TauCeti.SherringtonKirkpatrick.posSemidef_energyCovariance)).
- **The covariance of the energies** — under the disorder law, two configurations have energies with covariance `N ξ(R)` ([`covariance_energy_disorderLaw`](https://taucetiproject.org/docs/TauCeti/Probability/SherringtonKirkpatrick/Basic.html#TauCeti.SherringtonKirkpatrick.covariance_energy_disorderLaw)).
- **Power series preserve positive semidefiniteness** — if `K` is positive semidefinite and the coefficients are nonnegative, the entrywise sum `Σ c_p K^p` is positive semidefinite ([`Matrix.PosSemidef.of_hasSum_mul_pow`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/PosSemidef/PowerSeries.html#Matrix.PosSemidef.of_hasSum_mul_pow)). This is the general step behind the existence result above.

### Notable definitions and infrastructure

- **Mixtures and their covariance function.** A [mixture](https://taucetiproject.org/docs/TauCeti/Probability/SherringtonKirkpatrick/Basic.html#TauCeti.SherringtonKirkpatrick.Mixture) has coefficients with `β_0 = 0` and `Σ 2^p β_p² < ∞`. Its [covariance function](https://taucetiproject.org/docs/TauCeti/Probability/SherringtonKirkpatrick/Basic.html#TauCeti.SherringtonKirkpatrick.Mixture.covarianceFunction) `ξ` converges on `|t| ≤ 2` and can be differentiated termwise, which gives `ξ'`. The Sherrington–Kirkpatrick case `ξ = β² t²/2` is a named instance. No separate `θ(x) = x ξ'(x) − ξ(x)` is defined yet.
- **The disorder, the Gibbs law and the free energy.** The [disorder law](https://taucetiproject.org/docs/TauCeti/Probability/SherringtonKirkpatrick/Basic.html#TauCeti.SherringtonKirkpatrick.disorderLaw) is the Gaussian energy field together with i.i.d. external fields of law `κ`. On top of it sit the partition function, the Gibbs law and the [free energy](https://taucetiproject.org/docs/TauCeti/Probability/SherringtonKirkpatrick/Basic.html#TauCeti.SherringtonKirkpatrick.freeEnergy) `F_N = (1/N) E log Z_N`. These are the objects every later layer states its results about.
- **The spin overlap.** [`spinOverlap`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/QuadraticBinary/Overlap.html#TauCeti.spinOverlap) is the normalised dot product of two spin vectors. It is bounded by one in absolute value, and its matrix is positive semidefinite. The Hopfield model shares it.

### Roadmap coverage

Layer 1 is partial. Item 1.1 is mostly in place, but the replica average `ν(f)`, the law of the infinite overlap array, the coupling representations of `H` and the site and sign symmetries are not yet there. Items 1.2 to 1.5 have no declarations in the tree. Those items are Gaussian integration by parts for replicas, interpolation and comparison, concentration of `log Z_N`, and the bounds, convexity and superadditivity of `F_N`. Layers 2 to 8 are untouched. A search of the tree found nothing for the replica-symmetric equation, the Dovbysh–Sudakov representation, the Ghirlanda–Guerra identities, the Ruelle cascades, the Parisi functional or the Parisi formula.

## The frontier

- **Finish 1.1** — define the replica average `ν` and the overlap-array law. Then prove that the array is exchangeable and almost surely positive semidefinite with unit diagonal. Also prove the coupling representations, including the pair-coupling form of the Sherrington–Kirkpatrick model up to a random constant.
- **Gaussian integration by parts for replicas (1.2)** — prove the identity `E⟨Φ x(s¹)⟩ = E⟨Φ (Σ_l C(s¹, s^l) − n C(s¹, s^{n+1}))⟩` over a countable index set. The README routes it through Tau Ceti's multivariate Gaussian integration by parts, with a finite truncation.
- **Interpolation and comparison (1.3)** — the derivative formula for `E log Σ w e^{u_t}`, and the bound `|ΔE log Z| ≤ δ` when the covariances differ by at most `δ`. Both rest on 1.2.
- **Concentration of the free energy (1.4)** — a Gaussian tail bound for `log Σ_s w_s e^{g_s}`. It needs the Gaussian Poincaré and log-Sobolev inequalities from RandomMatrices.
- **Superadditivity and the limit of `F_N` (1.5)** — prove `M F_M + N F_N ≤ (M + N) F_{M+N}` for convex `ξ`, so that `F_N` converges. This needs 1.2 and 1.3.
