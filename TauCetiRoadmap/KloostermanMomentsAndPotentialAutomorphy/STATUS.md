<!--tauceti-status:v1 {"roadmap":"KloostermanMomentsAndPotentialAutomorphy","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"polynomiality of Z_k for k ≥ 5, the Kloosterman sheaves, the cohomology of the moments (§1.4), and the local monodromy and slopes (§§1.6–1.7)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the degree theorem for Z_k(p; T), the Euler factors and the conductor theorems; only the formulas, the Θ± combinatorics and the k ≤ 4 cases have landed","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"determinants and epsilon factors (§§10.1, 10.3), the §10.2 Hodge identification of G_d, the moment Euler factors and the completed L-functions","state":"partial"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"82447fdd09232abd6684ff305dd8884b013da69904b54c9b74766e605c5bf395","roadmap":"KloostermanMomentsAndPotentialAutomorphy","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: KloostermanMomentsAndPotentialAutomorphy

This file documents the status of the KloostermanMomentsAndPotentialAutomorphy roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the finite sums, is done. Three later layers are partial. In Layer 1 the moments and the coefficients of `Z_k(p; T)` are known to be integers. Layer 8 has its degree and conductor formulas as combinatorics. Layer 10 has the generic Euler product and the gamma factor `G_d`. No sheaf, connection, motive or Galois realization has been started. Polynomiality of `Z_k` is proved only for `k ≤ 4`, and no main theorem about the moment `L`-functions is proved.

### Named results

- **The trace on symmetric powers of a rank-two module** — for an endomorphism of a free rank-two module over any commutative ring, the trace on `Sym^n` is the Lucas sequence value `h_n(tr, det)` ([`LinearMap.trace_symmetricPower_map_eq_lucasU`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymmetricPower/Trace.html#LinearMap.trace_symmetricPower_map_eq_lucasU)).
- **Integrality of the moments** — for every complex additive character of a finite field, the symmetric-power Kloosterman moments are rational integers. The proof uses Galois invariance and needs no cohomology ([`exists_intCast_eq_symPowerKloostermanMoment`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Integrality.html#TauCeti.exists_intCast_eq_symPowerKloostermanMoment)).
- **Integer coefficients of the moment series** — every coefficient of `Z_k(p; T)` is a rational integer, for every prime and every `k`. The proof goes through closed-point `L`-series and the algebraic integrality of the Kloosterman root, not through the cohomology of §1.4 ([`exists_intCast_eq_coeff_symPowerKloostermanMomentSeries`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/EulerProduct.html#TauCeti.exists_intCast_eq_coeff_symPowerKloostermanMomentSeries)).
- **The low moment series** — `Z₁ = Z₂ = 1 − T`, `Z₃ = (1 − T)(1 − (p/3)p²T)`, and `Z₄` is `1 − T` at `p = 2` and `(1 − T)(1 − p²T)` at odd `p`, while `Z₀ = (1 − T)/(1 − pT)` is not a polynomial ([`symPowerKloostermanMomentSeries_three`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/LowMoments.html#TauCeti.symPowerKloostermanMomentSeries_three), [`symPowerKloostermanMomentSeries_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/LowMoments.html#TauCeti.symPowerKloostermanMomentSeries_four)).
- **The Euler product of power-series local factors** — if every local factor has constant term one and the `L`-series converges absolutely, the `L`-series is the product of the local series over all primes ([`LSeries_eulerProduct_ofPowerSeries_hasProd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerProduct/PowerSeries.html#ArithmeticFunction.LSeries_eulerProduct_ofPowerSeries_hasProd)).

### Notable definitions and infrastructure

- [The moment generating series](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Series.html#TauCeti.symPowerKloostermanMomentSeries) is characterized as [the unique series with constant term one that solves its differential equation](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Series.html#TauCeti.eq_symPowerKloostermanMomentSeries_iff). This criterion is how `Z_k` can be identified with an explicit polynomial.
- [The gamma factor `G_d(s) = π^{−ds/2} ∏_{j=1}^d Γ((s − j)/2)`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/GammaFactor.html#TauCeti.kloostermanGammaFactor) has its comparison with `∏ Γ_ℝ(s − j)`, its meromorphy and its exact poles. It is the archimedean ingredient of the completed functions `Λ_k` of §10.4.
- [The explicit moment degree](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Conductor.html#TauCeti.kloostermanMomentDegree), the sets `Θ±_p` and the odd and even conductors are the target values for the theorems of §§8.2, 8.5 and 8.6.

### Roadmap coverage

- **Layer 0 is done**, including the tower and power laws of §0.2 and the series `Z_k` of §0.3.
- **Layer 1 is partial.** Of §1.5, integrality and character independence of the moments and integer coefficients of `Z_k` are proved. Polynomiality is proved only for `k ≤ 4`. §§1.1–1.4 and 1.6–1.7, the sheaves, their cohomology and their local monodromy, are untouched.
- **Layer 8 is partial.** The formulas of §§8.2, 8.5 and 8.6 are done. The theorems relating them to `Z_k` and to the realizations are not, apart from the explicit checks at `k ≤ 4`.
- **Layer 10 is partial.** The generic Euler product of §10.4 and the definition and analytic facts of §10.2 are done. Still missing are the §10.2 theorem identifying `G_d` with the Hodge archimedean factor, the determinants and epsilon factors of §§10.1 and 10.3, and the moment Euler factors and completed functions.
- **Layers 2–7, 9 and 11 are untouched.**

## The frontier

- **Completed moment `L`-functions** (§10.4): with `G_d` and the generic Euler product in place, what remains is to define the moment Euler factors, `eulerCoeff` and `Λ_k`, `Λ′_k`, and to prove the formal identities. The values of the factors come from §§8.5–8.6, so only the definitions and formal facts are reachable now.
- **Polynomiality and degree of `Z_k`** (§§1.5, 8.2): integer coefficients are known, but polynomiality beyond `k = 4` is not. The roadmap's route is §1.4's characteristic-polynomial description, with the degree computed as a Swan conductor in §1.6.
- **Kloosterman sheaves and their moments** (Layer 1): realize the moments in `ℓ`-adic cohomology and compute the local monodromy of `Kl₂` at `∞`. This rests on CongruenceSpectralGap §4.2b.
- **Kloosterman connections** (Layer 2): the characteristic-zero side does not depend on Layer 1 until §4.5, and it can start once the `D`-module suppliers are available.
- **The gamma-factor theorem** (§10.2): proving that `G_d` is the archimedean factor of the moment motive needs the middle Hodge table of §6.6 and the sign of §10.1.
