<!--tauceti-status:v1 {"roadmap":"ColemanPowerSeries","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Galois actions on U∞ and the ℤ_p-module on principal units, the unramified coefficient tower E(ρ_n) with its Frobenius, and the semilocal tower","state":"partial"},{"id":"Layer 1","remaining":"root-product description of the norm (§§1.54–1.60) and the unramified half beyond the generic corrected norm: corrected projector, twisted evaluation and interpolation","state":"partial"},{"id":"Layer 2","remaining":"the Frobenius boundary 1−φ, the cyclotomic unit tower, the raw and normalized Coleman maps, and reciprocity","state":"partial"},{"id":"Layer 3","remaining":"everything except compactness of norm-fixed units (§3.15), starting with the kernel on norm-fixed units (§3.1)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"16f209bd0318958187976b3cba778403ffc4af54c452581339930d11933e6aa1","roadmap":"ColemanPowerSeries","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: ColemanPowerSeries

This file documents the status of the ColemanPowerSeries roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Coleman interpolation is done for the base tower `ℚ_p(ρ_n)`. So are everything it needs (the unit tower `U∞`, Coleman's norm and trace, and the norm limit) and the logarithmic derivative on norm-fixed units. Still partial: the Galois actions, the unramified and semilocal towers, the root-product norm and the whole Coleman-map layer from the Frobenius boundary on. Layer 3 has only compactness of the norm-fixed units, and Layer 4 has not begun.

### Named results

- **Coleman's interpolation theorem** (base case). Taking interpolating series is a topological isomorphism from norm-compatible systems of units of `ℚ_p(ρ_n)` onto the norm-fixed units of `ℤ_p[[T]]`, and the series takes the value `u_n` at `ζ_n−1` ([`TauCeti.padicCyclotomicField.colemanInterpolation`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/PadicTower/Interpolation.html#TauCeti.padicCyclotomicField.colemanInterpolation)).
- **Coleman's norm limit.** The iterated norms of a unit `u` converge to a norm-fixed unit `L(u)` at uniform precision, with `p^(k+1)` dividing `L(u) − N^[k]u`, and `L` is a continuous multiplicative retraction ([`PowerSeries.frobeniusNormLimitHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Frobenius/Limit.html#PowerSeries.frobeniusNormLimitHom)).
- **Coleman's trace formula.** The trace of `ℤ_p[[T]]` over itself through `F ↦ F((1+T)^p−1)` is `pψ`, for every prime ([`PowerSeries.trace_frobeniusAlgebra_eq_mul_psiSeries`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/FrobeniusTrace.html#PowerSeries.trace_frobeniusAlgebra_eq_mul_psiSeries)).
- **The norm and `ψ` under logarithmic differentiation.** For every unit `u`, `Δ(Nu) = ψ(Δu)`, so norm-fixed units have `ψ`-fixed logarithmic derivatives ([`PowerSeries.mahlerLogDeriv_map_norm_frobeniusAlgebra`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PowerSeries/LogDeriv.html#PowerSeries.mahlerLogDeriv_map_norm_frobeniusAlgebra)).
- **Separation by cyclotomic points.** A power series over `ℤ_p` is determined by its values at the points `ζ_n−1` ([`TauCeti.padicCyclotomicField.eq_of_forall_powerSeriesEval_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/PadicTower/PowerSeries.html#TauCeti.padicCyclotomicField.eq_of_forall_powerSeriesEval_eq)).

### Notable definitions and infrastructure

- [**The norm-compatible unit group**](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/PadicTower/UnitNormLimit.html#TauCeti.padicCyclotomicField.unitNormLimit) `U∞` is compact. It has a continuous residue map, a norm-compatible [Teichmüller section](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/PadicTower/Teichmuller.html#TauCeti.padicCyclotomicField.teichTower) and an injective signed Tate line.
- [**The logarithmic derivative on norm-fixed units**](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PowerSeries/LogDeriv.html#PowerSeries.frobeniusNormFixedLogDeriv) is a continuous homomorphism into `ψ`-fixed series. It is the first stage of the Coleman map.
- [**The corrected norm**](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Frobenius/Norm.html#PowerSeries.correctedNorm) `Σ⁻¹N` is defined for any coefficient automorphism `σ`, and its fixed subgroup `{N u = Σ u}` is compact.

### Roadmap coverage

- **Layer 0 is partial.** The base tower is done: its finite levels, `U∞` with its residue, principal subgroup and signed roots, the Teichmüller splitting and the Tate inclusion. Not in the tree index: the finite cyclotomic automorphisms acting on `U∞` and the `ℤ_p`-module on principal units (§0.77 and §0.162 on); the index has only the invariance of each level under `ℚ_p`-automorphisms. Also missing are the unramified coefficient tower `E(ρ_n)` with its Frobenius (§0.85 on) and the semilocal tower.
- **Layer 1 is partial.** Done:
  - the Frobenius algebra, basis, trace and norm with all their congruences;
  - continuity of `N` and the norm limit (§§1.34–1.44);
  - arithmetic evaluation, separation and base interpolation (§§1.61–1.76 and the base equivalence).

  Not found: the root-product description of the norm (§§1.54–1.60) and the unramified half beyond the generic corrected norm. That means the corrected projector, twisted evaluation and the unramified equivalence.
- **Layer 2 is partial.** Done: §§2.1–2.30, the logarithmic derivative, the cyclotomic unit series and the trace and norm of logarithmic derivatives. Not found: the Frobenius boundary (§2.31), the cyclotomic unit tower, the raw and normalized Coleman maps and reciprocity.
- **Layer 3 is partial.** Only §3.15, compactness of the norm-fixed units, is in the index. The kernel on norm-fixed units (§3.1) and everything after it are not.
- **Layer 4 is untouched.**

## The frontier

- **The kernel on norm-fixed units** (§3.1). Show that `Δu = 0` for a norm-fixed `u` exactly when `u` is a constant `c` with `c^(p−1)=1`. Both halves are already in the tree: the kernel of `Δ` over torsion-free rings and the norm-fixed constant units. What remains is to combine them for the restricted map.
- **The Frobenius boundary** (§2.31). Show that `F ↦ F − φ(F)` sends `ψ`-fixed series into the kernel of `ψ`. With the restricted logarithmic derivative in place, this is the next stage of the raw Coleman map.
- **The cyclotomic unit tower and the Coleman map** (§§2.32–2.39). Show that `(ρ_n^a−1)/(ρ_n−1)` is norm compatible with series `((1+T)^a−1)/T`, then compose interpolation, `Δ`, `1−φ` and the Amice transform into `Col₀` and `Col = −Col₀`. This needs the measures and Amice transform from PadicMeasuresIwasawaAlgebras.
- **Galois actions on `U∞`** (§0.77, §§0.162–0.166). These need the finite cyclotomic automorphisms acting coordinatewise and the `ℤ_p`-module on principal units. Only then can the Tate line be read as `ℤ_p(1)`, and the equivariance of interpolation be stated.
- **The unramified tower and twisted interpolation** (§0.85 on, §1.77 on). The corrected norm exists formally. The levels `E(ρ_n)`, the fixed-root Frobenius `σ_n` and the corrected projector are still needed.
