<!--tauceti-status:v1 {"roadmap":"KloostermanMomentsAndPotentialAutomorphy","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the Kloosterman sheaves, the cohomology of the moments (§1.4), integer coefficients and polynomiality of Z_k, and the local monodromy at ∞","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the degree theorem for Z_k(p; T), the Euler factors and the conductor theorems; only the explicit formulas and the Θ± combinatorics have landed","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"determinants, gamma and epsilon factors (§§10.1–10.3), the moment Euler factors and the completed L-functions; the generic Euler product of §10.4 is done","state":"partial"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"82447fdd09232abd6684ff305dd8884b013da69904b54c9b74766e605c5bf395","roadmap":"KloostermanMomentsAndPotentialAutomorphy","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: KloostermanMomentsAndPotentialAutomorphy

This file documents the status of the KloostermanMomentsAndPotentialAutomorphy roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the finite sums, is done: traces, moments, the tower law for Galois fields and the generating series `Z_k(p; T)` are all in place. Three later layers are partial. The moments are known to be rational integers (Layer 1, §1.5), the degree and conductor formulas of Layer 8 exist as combinatorics, and the generic Euler-product theory of §10.4 has landed. None of the sheaves, connections, motives or Galois realizations has been started, and so none of the main theorems about `Z_k` for `k ≥ 3` is proved.

### Named results

- **The trace on symmetric powers of a rank-two module**: for an endomorphism of a free rank-two module over any commutative ring, the trace on `Sym^n` is `h_n(tr, det)`, the Lucas sequence value ([`LinearMap.trace_symmetricPower_map_eq_lucasU`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymmetricPower/Trace.html#LinearMap.trace_symmetricPower_map_eq_lucasU)).
- **Integrality of the moments**: the symmetric-power Kloosterman moments of every complex additive character of a finite field are rational integers. The proof uses Galois invariance and needs no cohomology ([`exists_intCast_eq_symPowerKloostermanMoment`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Integrality.html#TauCeti.exists_intCast_eq_symPowerKloostermanMoment)).
- **The second moment**: for a nontrivial character the second symmetric-power moment is `−1` ([`symPowerKloostermanMoment_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/SymmetricPowerMoment.html#TauCeti.symPowerKloostermanMoment_two)). It follows from a bilinear orthogonality relation for twisted Kloosterman sums ([`sum_kloostermanSum_mul_kloostermanSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Moment.html#TauCeti.sum_kloostermanSum_mul_kloostermanSum)).
- **The low generating series**: for every prime `p`, `Z₁ = Z₂ = 1 − T`, and `Z₀ = (1 − T)/(1 − pT)` is not a polynomial ([`symPowerKloostermanMomentSeries_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Series.html#TauCeti.symPowerKloostermanMomentSeries_two), [`symPowerKloostermanMomentSeries_zero_ne_polynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Series.html#TauCeti.symPowerKloostermanMomentSeries_zero_ne_polynomial)).
- **The Euler product of power-series local factors**: if every local factor has constant term one and the `L`-series converges absolutely, the `L`-series is the product of the local series over all primes ([`LSeries_eulerProduct_ofPowerSeries_hasProd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EulerProduct/PowerSeries.html#ArithmeticFunction.LSeries_eulerProduct_ofPowerSeries_hasProd)).

### Notable definitions and infrastructure

- [The moments over `𝔽_{p^m}`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/SymmetricPowerMoment.html#TauCeti.symPowerKloostermanMomentAt) use the canonical character of the Galois field. For `m ≠ 0` they are [written out as the explicit sum](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/SymmetricPowerMoment.html#TauCeti.symPowerKloostermanMomentAt_eq_sum) of the roadmap's restatement, with `ZMod.stdAddChar` and the trace. The [power law along an embedding](https://taucetiproject.org/docs/TauCeti/NumberTheory/AddCharacter/GaloisField.html#TauCeti.FiniteField.stdAddChar_galoisField_algebraMap) relates the characters of different extensions.
- [The moment generating series](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Series.html#TauCeti.symPowerKloostermanMomentSeries) is characterized as [the unique series with constant term one that solves its differential equation](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Series.html#TauCeti.eq_symPowerKloostermanMomentSeries_iff). It is [defined over `ℚ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Integrality.html#TauCeti.exists_map_eq_symPowerKloostermanMomentSeries). Identifying `Z_k` with a reciprocal characteristic polynomial can go through the uniqueness criterion.
- [The explicit moment degree](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Conductor.html#TauCeti.kloostermanMomentDegree), the sets `Θ±_p` and the odd and even conductors are the target values for the degree and conductor theorems of §§8.2, 8.5 and 8.6.

### Roadmap coverage

- **Layer 0 is done.** This includes §0.2's tower and power laws for `𝔽_{p^m} ⊆ 𝔽_{p^{m′}}`, the existence of embeddings exactly when `m ∣ m′`, and the explicit-sum form of the moments.
- **Layer 1 is partial.** Of §1.5, integrality and character independence of the moments are proved. Integer coefficients and polynomiality of `Z_k` are not. §§1.1–1.4 and 1.6–1.7, the sheaves, their cohomology and local monodromy, are untouched.
- **Layer 8 is partial.** The combinatorial statements of §§8.2, 8.5 and 8.6 are done. The theorems that relate them to `Z_k` and the realizations are not.
- **Layer 10 is partial.** The generic Euler-product facts of §10.4 are proved: multiplicativity, prime-power coefficients, the product formula and the removal of finitely many factors at the level of the `L`-series. The determinants, gamma and epsilon factors (§§10.1–10.3), the moment Euler factors and the completed functions are not.
- **Layers 2–7, 9 and 11 are untouched.**

## The frontier

- **Completed `L`-functions** (§10.4): define the moment Euler factors and the gamma factor `G_d(s)`, and state the effect of removing Euler factors on the completed function. The values the factors should take come from §§8.5–8.6, so only the definitions and formal identities are reachable now.
- **Integer coefficients and polynomiality of `Z_k`** (§1.5, §8.2): the moments are integers, but beyond `k ≤ 2` the series `Z_k` is only known to have rational coefficients. Following the roadmap, the general case comes from §1.4's description of `Z_k` as a characteristic polynomial, so it waits on the Kloosterman sheaf.
- **Kloosterman sheaves and their moments** (Layer 1): realize the moments in `ℓ`-adic cohomology and compute the local monodromy of `Kl₂` at `∞`. This rests on CongruenceSpectralGap §4.2b.
- **Kloosterman connections** (Layer 2): the characteristic-zero side is independent of Layer 1 until §4.5. It can start once the `D`-module suppliers are available.
- **The degree and conductor theorems** (§§8.2, 8.5–8.6): the formulas are in place. Their proofs need the Swan-conductor computation of §1.6 and the Galois realizations of Layer 7.
