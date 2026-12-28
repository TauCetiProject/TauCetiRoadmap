<!--tauceti-status:v1 {"roadmap":"ColemanPowerSeries","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Galois and completed-group actions on U∞, the ℤ_p-module on principal units, the unramified coefficient tower E(ρ_n) and the semilocal tower","state":"partial"},{"id":"Layer 1","remaining":"continuity of N, the norm limit, root-product norm, arithmetic evaluation and base interpolation, and the unramified half from §1.77","state":"partial"},{"id":"Layer 2","remaining":"trace and norm of logarithmic derivatives, the cyclotomic unit tower, raw and normalized Coleman maps, reciprocity","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"16f209bd0318958187976b3cba778403ffc4af54c452581339930d11933e6aa1","roadmap":"ColemanPowerSeries","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: ColemanPowerSeries

This file documents the status of the ColemanPowerSeries roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The base tower up to `U∞` with its Teichmüller splitting and signed Tate line is in place, as are the Frobenius basis, Coleman's trace `τ = pψ`, the determinant norm with all its congruences, the logarithmic derivative and the cyclotomic unit series. The norm limit, interpolation, the Coleman map, reciprocity, the Galois actions and the unramified tower do not exist yet, and Layers 3 and 4 have not begun.

### Named results

- **Coleman's norm iteration congruence** — for a unit `u` of `ℤ_p[[T]]` and `k₁ ≤ k₂`, `p^(k₁+1)` divides `N^[k₂]u − N^[k₁]u`. This is the estimate that makes the iterated norms converge to a norm-fixed unit ([`PowerSeries.natCast_pow_succ_dvd_iterate_norm_frobeniusAlgebra_sub_iterate`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Frobenius/Congruence.html#PowerSeries.natCast_pow_succ_dvd_iterate_norm_frobeniusAlgebra_sub_iterate)).
- **Coleman's trace formula** — for every prime, the trace of multiplication in `ℤ_p[[T]]` over itself through `F ↦ F((1+T)^p−1)` is `p` times the bounded averaging operator `ψ` ([`PowerSeries.trace_frobeniusAlgebra_eq_mul_psiSeries`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/FrobeniusTrace.html#PowerSeries.trace_frobeniusAlgebra_eq_mul_psiSeries)).
- **The integral closure in a prime-power cyclotomic extension** — over an integrally closed domain in which `p` is prime, the integers of the `p^k`-th cyclotomic extension are `R[ζ−1]` ([`IsPrimitiveRoot.integralClosure_eq_adjoin_sub_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/IntegralClosure.html#IsPrimitiveRoot.integralClosure_eq_adjoin_sub_one)).
- **The Frobenius power basis** — if `R` is `p`-adically complete and `p` is a nonzerodivisor, then `R[[T]]` is free over itself through Frobenius substitution, with basis `(1+T)^i` for `i<p` ([`PowerSeries.frobeniusBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Frobenius/Basis.html#PowerSeries.frobeniusBasis)).
- **The logarithmic derivative of a cyclotomic unit series** — for a unit `a`, the series `u_a = ((1+T)^a−1)/T` has `Δ(u_a) = (a−1) − F_a`, where `F_a` is the smoothing series ([`PowerSeries.mahlerLogDeriv_cyclotomicSeriesUnit`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/CyclotomicSeries.html#PowerSeries.mahlerLogDeriv_cyclotomicSeriesUnit)).

### Notable definitions and infrastructure

- [**The norm-compatible unit group**](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/PadicTower/UnitNormLimit.html#TauCeti.padicCyclotomicField.unitNormLimit) `U∞` of the tower `ℚ_p(ρ_n)` is compact and has a continuous residue map.
  - A norm-compatible [Teichmüller section](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/PadicTower/Teichmuller.html#TauCeti.padicCyclotomicField.teichTower) splits off the residue.
  - The principal part contains the continuous, injective [signed Tate line](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/PadicTower/Tate.html#TauCeti.padicCyclotomicField.signedTateTower), defined for every prime.
- [**The norm-fixed units**](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Frobenius/Norm.html#PowerSeries.frobeniusNormFixedUnits) `{u : N(u)=u}` are the exact domain of Coleman interpolation. Their constant members are the `c` with `c^(p−1)=1`. The norm is computed on the generators, with `N(1+T)=(−1)^(p−1)(1+T)`.
- [**The Mahler logarithmic derivative**](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/MahlerDerivation.html#PowerSeries.mahlerLogDeriv) `Δf = (1+T)f′/f` has product, inverse and chain rules. It scales by `r` under `(1+T)^r−1`, and over torsion-free rings its kernel is exactly the constant units.

### Roadmap coverage

**Layer 0 is partial.**
- *Done:* §§0.1–0.76, 0.104–0.105 and 0.151–0.161. That is:
  - the finite levels of the base tower;
  - `U∞` with its residue, principal subgroup and signed roots;
  - the Teichmüller section and the residue/principal splitting;
  - the Tate inclusion.
- *Not found in the tree index:*
  - Galois and completed-group actions on `U∞`, and the `ℤ_p`-module structure on principal units (§0.162 on);
  - the unramified coefficient tower `E(ρ_n)` with its Frobenius (§0.85 on);
  - the semilocal tower.

**Layer 1 is partial.**
- *Done:* roughly §§1.1–1.33, 1.35 and 1.45–1.50. That is:
  - the Frobenius algebra, coordinates and basis;
  - the multiplication matrix;
  - the trace with `τ = pψ` and its root-sum description;
  - the determinant norm with its values and norm-fixed units;
  - all the norm congruences through the iteration congruence.
- *Not found:*
  - continuity of `N` (§1.34);
  - the norm limit (§§1.36–1.44);
  - the derivation and root-product descriptions of the norm (§§1.51–1.60);
  - arithmetic evaluation and interpolation (from §1.61);
  - the whole unramified half (from §1.77).

**Layer 2 is partial.**
- *Done:* §§2.1–2.25, the logarithmic derivative and the cyclotomic unit and smoothing series.
- *Not found:* anything from §2.26 on.

**Layers 3 and 4 are untouched.**

## The frontier

- **The norm limit** (§§1.34, 1.36–1.44): the iteration congruence is proved, so the iterated norms of a unit are coefficientwise Cauchy. What remains is continuity of `N`, the limit `L(u)`, and the proofs that it is norm-fixed, multiplicative, continuous and has uniform precision `p^(k+1)`.
- **Trace and norm of logarithmic derivatives** (§§2.26–2.28): show `τ(Δu) = pΔ(Nu)`, hence `Δ(Nu) = ψ(Δu)`. Then logarithmic derivatives of norm-fixed units are `ψ`-fixed. This needs the derivative of the Frobenius multiplication matrix (§§1.51–1.53), which is not yet there.
- **Arithmetic evaluation and base Coleman interpolation** (§§1.61–1.76 and the interpolation equivalence): these need the norm limit. Separation by cyclotomic evaluations also needs Weierstrass preparation, which the README assigns to PadicMeasuresIwasawaAlgebras.
- **Galois actions on `U∞`** (§§0.162–0.166): only the Galois property of consecutive levels is in the index. The finite cyclotomic automorphisms, the coordinatewise action and the `ℤ_p`-module on principal units are all still needed before the Tate line can be read as `ℤ_p(1)`.
- **The unramified coefficient tower** (§0.85 on, §1.77 on): this needs the levels `E(ρ_n)` and the fixed-root Frobenius `σ_n`.
