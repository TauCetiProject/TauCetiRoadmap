<!--tauceti-status:v1 {"roadmap":"Polylogarithms","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 2","remaining":"blochWigner_lobachevsky, ideal-tetrahedron volume, descent to the pre-Bloch group, the weight-two cocycle and Borel normalization","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"0384f927378dc7ae6dc6fcad4c633e86b2f9ff6f1f447225d6fae7195312606e","roadmap":"Polylogarithms","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: Polylogarithms

This file documents the status of the Polylogarithms roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two analytic pieces of Layer 2 are in place: Kummer's reduction of the Bloch–Wigner function D to the unit circle, and the full list of properties the roadmap asks of Lobachevsky's function. The rest of Layer 2 has not landed: the triangle formula linking D to Λ, ideal-tetrahedron volumes, the descent to the pre-Bloch group, the group cocycle and the Borel normalization. Layers 3–6 have not begun.

### Named results

- **Kummer's reduction of the Bloch–Wigner dilogarithm** — for z ≠ 0, 1, D(z) is half the sum of D at the unit-circle points u/ū for u = z, 1/(1−z), 1−1/z, reducing D to its values on the circle ([`blochWigner_kummer`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/BlochWigner.html#TauCeti.Polylog.blochWigner_kummer)).
- **The Fourier series of Lobachevsky's function** — Λ(θ) = ½∑_{m≥1} sin(2mθ)/m², with absolute convergence and uniform convergence on the whole real line ([`hasSum_lobachevsky`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/Lobachevsky.html#TauCeti.Polylog.hasSum_lobachevsky), [`tendstoUniformly_lobachevsky`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/Lobachevsky.html#TauCeti.Polylog.tendstoUniformly_lobachevsky)).
- **Lobachevsky's function as a dilogarithm value** — Λ(θ) = ½ Im Li₂(e^{2iθ}), the bridge from the integral definition to the polylogarithm side ([`lobachevsky_eq_im_polylog_two`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/Lobachevsky.html#TauCeti.Polylog.lobachevsky_eq_im_polylog_two)).
- **The duplication formula for Lobachevsky's function** — Λ(2θ) = 2Λ(θ) + 2Λ(θ+π/2), alongside oddness, π-periodicity and the reflection Λ(π−θ) = −Λ(θ) ([`lobachevsky_two_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/Lobachevsky.html#TauCeti.Polylog.lobachevsky_two_mul)).
- **The conjugation rule for D** — D(z̄) = −D(z) for every z, including on the branch cut, together with the vanishing of D on the real axis ([`blochWigner_conj`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/BlochWigner.html#TauCeti.Polylog.blochWigner_conj)).

### Notable definitions and infrastructure

- **Lobachevsky's function** ([`lobachevsky`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/Lobachevsky.html#TauCeti.Polylog.lobachevsky)) is defined for every real θ by Λ(θ) = −∫₀^θ log|2 sin t| dt, with the integrand shown integrable across its logarithmic singularities at multiples of π. Its derivative −log|2 sin θ| away from those points is also proved, so it can be differentiated against D.
- **Calculus of D along the circle**: derivative and continuity lemmas for t ↦ D(u(t)/conj u(t)), such as [`HasDerivAt.blochWigner_div_conj`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/BlochWigner.html#HasDerivAt.blochWigner_div_conj), let identities in D whose arguments run over unit-circle points be differentiated. They landed with the Kummer reduction.

### Roadmap coverage

Layer 2 is partial. §2.5, the Kummer reduction, is done. In §2.4 the Lobachevsky-function part is done (oddness, periodicity, reflection, duplication, the Fourier series with absolute and uniform convergence), but `blochWigner_lobachevsky` and all of the hyperbolic geometry are absent: the upper-half-space model, ideal regions and their finite volume, and `idealTetrahedron_volume`. §§2.1–2.3 (descent to the pre-Bloch group and the embedding regulator, the measurable cocycle and the rational K-theory adapter, and the Borel normalization) have nothing landed. Layers 3–6 (the weight-three group B₃(F) and Goncharov's theorem, the inductive groups Bₙ(F) and Zagier's statements, logarithmic currents and the cubical regulator, and the regulator diagnostics) are untouched.

## The frontier

- **The triangle formula `blochWigner_lobachevsky`** — prove D(z) = Λ(α) + Λ(β) + Λ(γ) for Im z > 0, with α, β, γ the angles of the triangle 0, 1, z, including that they are positive and sum to π. D, Λ and derivative formulas for both are now available.
- **Descent of D to the rational pre-Bloch group (§2.1)** — define `blochWignerDesc` and the embedding regulator `weightTwoRegulator`, with its sign behaviour under conjugate embeddings. The README names the five-term relation from PolylogarithmFunctions and the pre-Bloch group from K3BlochGroups as its inputs.
- **Hyperbolic ideal tetrahedra (§2.4)** — the upper-half-space model with its SL₂(ℂ) action, ideal regions with their compact truncations, finite volume, and then the signed volume equal to D(z). The README routes this through the metric interfaces of GeometricTopology and DifferentialGeometry, and it needs the triangle formula above.
- **The weight-three group B₃(F) (Layer 3.1)** — the quotient by inversion, the three-term relation and Goncharov's 22-term relation, with the differential [x]₃ ↦ [x]₂ ⊗ u(x) shown well defined. This is the entry point to the roadmap's summit, Zagier's statement in weight three.
- **The weight-two cocycle and Borel normalization (§§2.2–2.3)** — the projective cocycle D(r) on four points, its measurable class and the scalar calibration against Borel's regulator. This depends on a large rational K-theory adapter and several supplier roadmaps.
