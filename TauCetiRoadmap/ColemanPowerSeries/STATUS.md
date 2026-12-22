<!--tauceti-status:v1 {"roadmap":"ColemanPowerSeries","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Teichmüller splitting and Tate line in U∞, Galois actions on the unit tower, the unramified coefficient tower E(ρ_n) and the semilocal tower","state":"partial"},{"id":"Layer 1","remaining":"Coleman determinant norm, norm congruences and norm-limit convergence, base and unramified Coleman interpolation","state":"partial"},{"id":"Layer 2","remaining":"trace and norm of logarithmic derivatives, the cyclotomic unit tower, raw and normalized Coleman maps, reciprocity","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"16f209bd0318958187976b3cba778403ffc4af54c452581339930d11933e6aa1","roadmap":"ColemanPowerSeries","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: ColemanPowerSeries

This file documents the status of the ColemanPowerSeries roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The base cyclotomic tower is in place through the norm-compatible unit group `U∞` and its principal subgroup. On the formal side, the Frobenius basis, Coleman's trace with `τ = pψ`, the logarithmic derivative and the cyclotomic unit series are done. Coleman's determinant norm has not been defined, so neither the norm limit, interpolation, the Coleman map nor reciprocity exists yet. Layers 3 and 4 have not begun.

### Named results

- **Coleman's trace formula** — for every prime, the trace of multiplication in `ℤ_p[[T]]` over itself through `F ↦ F((1+T)^p−1)` is `p` times the bounded averaging operator `ψ`. After Frobenius substitution it is also the sum of the `p` root translates ([`PowerSeries.trace_frobeniusAlgebra_eq_mul_psiSeries`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/FrobeniusTrace.html#PowerSeries.trace_frobeniusAlgebra_eq_mul_psiSeries)).
- **The integral closure in a prime-power cyclotomic extension** — over an integrally closed domain in which `p` is prime, the integers of the `p^k`-th cyclotomic extension are `R[ζ−1]`. ([`IsPrimitiveRoot.integralClosure_eq_adjoin_sub_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/IntegralClosure.html#IsPrimitiveRoot.integralClosure_eq_adjoin_sub_one)).
- **The Frobenius power basis** — if `R` is `p`-adically complete and `p` is a nonzerodivisor, then `R[[T]]` is free over itself through Frobenius substitution, with basis `(1+T)^i` for `i<p` ([`PowerSeries.frobeniusBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Frobenius/Basis.html#PowerSeries.frobeniusBasis)).
- **Twisting of the logarithmic derivative** — substituting `(1+T)^r−1` multiplies `Δ` by `r`, for `r` in any binomial ring, `ℤ_p` included. Galois-equivariance of the Coleman map rests on this ([`PowerSeries.mahlerLogDeriv_eq_smul_subst_binomialSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/MahlerDerivation.html#PowerSeries.mahlerLogDeriv_eq_smul_subst_binomialSeries)).
- **The logarithmic derivative of a cyclotomic unit series** — for a unit `a`, the series `u_a = ((1+T)^a−1)/T` has `Δ(u_a) = (a−1) − F_a`, where `F_a` is the smoothing series ([`PowerSeries.mahlerLogDeriv_cyclotomicSeriesUnit`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/CyclotomicSeries.html#PowerSeries.mahlerLogDeriv_cyclotomicSeriesUnit)).

### Notable definitions and infrastructure

- [**The local cyclotomic tower**](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/PadicTower/Basic.html#TauCeti.padicCyclotomicField) `ℚ_p(ρ_n)` sits inside a fixed algebraic closure. Each level has a local integer ring with residue field `ZMod p`, a continuous relative norm to the level below, and convergent evaluation of `ℤ_p[[T]]` at `ρ_n−1`.
- [**The norm-compatible unit group**](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/PadicTower/UnitNormLimit.html#TauCeti.padicCyclotomicField.unitNormLimit) `U∞` is compact and has a continuous residue map to `(ZMod p)ˣ`. Its kernel, the [principal subgroup](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/PadicTower/UnitNormLimit.html#TauCeti.padicCyclotomicField.principalNormCompatibleUnits), is closed and compact and contains the signed root system `(−1)^(p+1)ρ_n`.
- [**The Mahler logarithmic derivative**](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/MahlerDerivation.html#PowerSeries.mahlerLogDeriv) `Δf = (1+T)f′/f` is defined over any commutative ring. It has product, inverse and chain rules, and over torsion-free rings its kernel is exactly the constant units.

### Roadmap coverage

**Layer 0 is partial.**
- *Done:* the finite levels of the base tower, and `U∞` with compactness, the constant residue, the principal subgroup and the signed root system, roughly §§0.1–0.75, 0.104–0.105 and 0.151–0.158.
- *Not found in the tree index:*
  - the Teichmüller splitting of `U∞`;
  - the Tate-line inclusion;
  - Galois and completed-group actions on this tower;
  - the unramified coefficient tower `E(ρ_n)` with its Frobenius;
  - the semilocal tower.

**Layer 1 is partial.**
- *Done:* the Frobenius algebra, its coordinates and basis, continuity of the coordinates, the multiplication matrix and the integral trace, including `τ = pψ` and the root-sum description, roughly §§1.1–1.13, 1.17–1.19, 1.33, 1.35 and 1.45–1.50.
- *Not done:* the determinant norm and everything that depends on it. That covers norm congruences, the norm limit, separation and interpolation, and the whole unramified half from §1.77.

**Layer 2 is partial.**
- *Done:* the logarithmic derivative with its rules and substitution identities, and the cyclotomic unit and smoothing series with their positive- and negative-parameter logarithmic derivatives, roughly §§2.1–2.25.
- *Not done:* from §2.26 on. This includes the trace and norm of logarithmic derivatives, the fixed-space boundary, the cyclotomic unit tower, the raw and normalized Coleman maps, and reciprocity.

**Layers 3 and 4 are untouched.**

## The frontier

- **Coleman's determinant norm** (§§1.14–1.16, 1.22–1.25): define `N` as the determinant of the multiplication matrix and compute `N(1+T) = s(1+T)` and `N(T) = sT`. The basis, the matrix and its trace are all in place.
- **The Teichmüller splitting and Tate line in `U∞`** (§§0.76, 0.159–0.161): the unit group, its residue map and the signed root system are now available to split against.
- **Norm congruences, the norm limit and interpolation** (§§1.26–1.44, 1.66–1.102): these need the norm above. Separation by evaluations also needs Weierstrass preparation, which the README says PadicMeasuresIwasawaAlgebras supplies.
- **The cyclotomic unit tower and the Coleman map** (§§2.26–2.39): the series side is done. What remains is norm compatibility of the evaluated cyclotomic units, `ψ`-fixedness of logarithmic derivatives of norm-fixed units, and the raw map `Col₀`. These depend on interpolation and on the measures and Amice transforms from PadicMeasuresIwasawaAlgebras.
- **The unramified coefficient tower** (§0.85 onward): this needs the levels `E(ρ_n)` and the fixed-root Frobenius `σ_n`.
