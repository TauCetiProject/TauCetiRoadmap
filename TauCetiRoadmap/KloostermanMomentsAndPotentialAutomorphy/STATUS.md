<!--tauceti-status:v1 {"roadmap":"KloostermanMomentsAndPotentialAutomorphy","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the generating series Z_k(p; T) of §0.3, and the specialization of the moments to traceChar p m with the tower law","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the degree theorem for Z_k(p; T), the Euler factors and the conductor theorems; only the explicit formulas and the Θ± combinatorics have landed","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"0e7f28f887989e8db23af41a0f6d0b1ab18460c8c23f26257f1f5bfc47332740","roadmap":"KloostermanMomentsAndPotentialAutomorphy","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: KloostermanMomentsAndPotentialAutomorphy

This file documents the status of the KloostermanMomentsAndPotentialAutomorphy roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the finite sums, is mostly built. The symmetric-power traces and the moments over an arbitrary finite field are in place, but the generating series `Z_k(p; T)` is not. Layer 8 has its explicit degree and conductor formulas as combinatorics, without the theorems that connect them to cohomology. Nothing has landed for the sheaves, connections, motives, Galois realizations or functional equations of Layers 1–7 and 9–11.

### Named results

- **The trace on symmetric powers of a rank-two module**: for an endomorphism of a free rank-two module over any commutative ring, the trace on `Sym^n` is `h_n(tr, det)`, the Lucas sequence value ([`LinearMap.trace_symmetricPower_map_eq_lucasU`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymmetricPower/Trace.html#LinearMap.trace_symmetricPower_map_eq_lucasU)).
- **Character independence of the moments**: any two nontrivial additive characters of a finite field give the same symmetric-power moments ([`symPowerKloostermanMoment_eq_of_ne_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/SymmetricPowerMoment.html#TauCeti.symPowerKloostermanMoment_eq_of_ne_one)).
- **The second moment**: for a nontrivial character, the second symmetric-power moment is `−1`, because the squares of the Kloosterman sums add up to `q(q − 1) − 1` ([`symPowerKloostermanMoment_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/SymmetricPowerMoment.html#TauCeti.symPowerKloostermanMoment_two), [`sum_sq_kloostermanSum_one_units`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Moment.html#TauCeti.sum_sq_kloostermanSum_one_units)).
- **Bilinear orthogonality of Kloosterman sums**: summing the product of two twisted Kloosterman sums over the second frequency gives `#R · η(−1)` times a single Kloosterman sum. This holds over any finite commutative ring with a primitive character ([`sum_kloostermanSum_mul_kloostermanSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Moment.html#TauCeti.sum_kloostermanSum_mul_kloostermanSum)).
- **The odd conductor as a product of square-free parts**: `Π_p p^{|Θ⁻_p|}` equals the product of the square-free parts of the odd `j ≤ k` ([`kloostermanOddConductor_eq_prod_oddExpPart`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Conductor.html#TauCeti.kloostermanOddConductor_eq_prod_oddExpPart)). Its even counterpart is a [product of odd radicals](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Conductor.html#TauCeti.kloostermanEvenConductor_eq_prod_prod_primeFactors).

### Notable definitions and infrastructure

- [The symmetric-power moment](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/SymmetricPowerMoment.html#TauCeti.symPowerKloostermanMoment) sums `h_k(−Kl₂(a), q)` over the units of a finite field. It uses the Lucas sequence for `h_k`, and the trace theorem above identifies that with the trace on `Sym^k`. The moment is invariant under rescaling the character and under field isomorphisms, so it is ready to feed the generating series.
- [The explicit moment degree](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Conductor.html#TauCeti.kloostermanMomentDegree) is defined together with its reduction to `⌊(k + 1)/2⌋` for `p > k` and to `(k + 1)/2 − |Θ⁺_p| − |Θ⁻_p|` at odd `k` and odd `p`. It is the target value for the degree theorem of §8.2.
- The sets [`Θ⁺_p`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Conductor.html#TauCeti.kloostermanThetaPlus) and [`Θ⁻_p`](https://taucetiproject.org/docs/TauCeti/NumberTheory/KloostermanSum/Conductor.html#TauCeti.kloostermanThetaMinus) are defined, with `|Θ⁺_p| + |Θ⁻_p| = ⌊(k + p)/(2p)⌋` and `Θ⁺_2 = ∅`. They index the extra Euler-factor lines and the conductor exponents at odd primes.

### Roadmap coverage

**Layer 0 is partial.**

- §0.1 is essentially done: the trace theorem, the identification with the complete homogeneous symmetric polynomial and with Chebyshev `U`, and compatibility with ring homomorphisms.
- Most of §0.2 is done: the moment, scaling, field-isomorphism transport, and the zeroth, first and second moments.
- §0.2 still lacks the specialization to the standard character `traceChar p m` of `𝔽_{p^m}` with its tower law. Only the power law for a lifted character on the image of the base field has landed.
- §0.3 is untouched.

**Layer 8 is partial.** The combinatorial statements in §§8.2, 8.5 and 8.6 are done, but none of the theorems are: polynomiality and degree of `Z_k(p; T)`, Euler factors as inertia invariants, and the conductor of `V_{k,ℓ}`.

**Layers 1–7 and 9–11 are untouched.**

## The frontier

- **The moment generating series `Z_k(p; T)`** (§0.3): define it through `PowerSeries.exp`, prove the Newton recursion for its coefficients, and derive `Z₁ = Z₂ = 1 − T` and `Z₀ = (1 − T)/(1 − pT)` from the moment values already proved.
- **Moments over `𝔽_{p^m}`** (§0.2): identify the general moment at `traceChar p m` with the roadmap's `moment p k m` and the `Suggested.lean` restatements, and prove the tower law. The restriction-is-a-power lemma [`AddChar.liftTrace_algebraMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/AddCharacter/LiftTrace.html#AddChar.liftTrace_algebraMap) is one ingredient.
- **Kloosterman sheaves and their moments** (Layer 1): realize the moments in `ℓ`-adic cohomology and compute the local monodromy of `Kl₂` at `∞`. This rests on CongruenceSpectralGap §4.2b, which provides the `ℓ`-adic sheaf, its Swan conductor and the Deligne bound.
- **Kloosterman connections** (Layer 2): the characteristic-zero side is independent of Layer 1 until §4.5. It can start on the `D`-module suppliers whenever they are available.
- **The degree and conductor theorems** (§§8.2, 8.5–8.6): the formulas are in place. Their proofs need the Swan-conductor computation of §1.6 and the Galois realizations of Layer 7.
