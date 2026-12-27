<!--tauceti-status:v1 {"roadmap":"PrimeDetectingSieves","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 sifted sums S(w; d, z) with Legendre's identity, and §0.2 Buchstab's identity (one-step and iterated)","state":"partial"},{"id":"Layer 1","remaining":"the Buchstab function, de Bruijn's count of rough numbers, sums over prime tuples, and the limit e^{−γ}","state":"untouched"},{"id":"Layer 2","remaining":"sine-kernel cross-condition removal, Harman's fundamental theorem, reflection of the Type II range","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"b08710a75ccec665733a7e4c2c1b923cecda940da6220d6699fddc04c2d95f47","roadmap":"PrimeDetectingSieves","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: PrimeDetectingSieves

This file documents the status of the PrimeDetectingSieves roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Heath-Brown's identity (§0.3) is proved in full, so one of the four headline theorems is done. The rest of Layer 0 is open: weighted sifted sums, Legendre's identity in this roadmap's convention, and Buchstab's identity. Layers 1, 2 and 3 have not begun: the Buchstab function, Harman's fundamental theorem and the asymptotic comparison theorem.

### Named results

- **Heath-Brown's identity** — for `n ≤ z^K`, `Λ(n) = ∑_{j=1}^{K} (−1)^{j−1} C(K, j) (μ_z^{*j} * ζ^{*(j−1)} * log)(n)`, which writes the von Mangoldt function through short Möbius factors ([`heathBrown_identity`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/HeathBrown.html#ArithmeticFunction.heathBrown_identity)).
- **The Möbius companion of Heath-Brown's identity** — the same expansion without the logarithm gives `μ(n)` over any ring, for every `n < (z + 1)^K`, a slightly longer range than the roadmap asks for ([`moebius_eq_sum_truncMoebius`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/HeathBrown.html#ArithmeticFunction.moebius_eq_sum_truncMoebius)).
- **The binomial truncation identity** — any arithmetic function `f` satisfies `f(n) = ∑_j (−1)^{j−1} C(K, j) (f * ζ * μ_z^{*j} * ζ^{*(j−1)})(n)` for `n < (z + 1)^K`. Both identities above are special cases ([`apply_eq_sum_truncMoebius`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/HeathBrown.html#ArithmeticFunction.apply_eq_sum_truncMoebius)).

### Notable definitions and infrastructure

- **The truncated Möbius function** `μ_z`. It equals `μ` up to `z` and `0` beyond, with `ζ * μ_z` equal to the unit up to `z`. These are the short Möbius factors that the Type I/Type II decompositions of the later layers would cut into ranges ([`truncMoebius`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/TruncatedMoebius.html#ArithmeticFunction.truncMoebius)).
- **Vanishing of convolution powers**: if `g` vanishes below `N`, its `K`-th Dirichlet power vanishes below `N^K`. This is the step that turns the local identity `ζ * μ_z = 1` on `[1, z]` into an exact identity up to `z^K` ([`pow_apply_eq_zero_of_lt_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/Defs.html#ArithmeticFunction.pow_apply_eq_zero_of_lt_pow)).

### Roadmap coverage

Layer 0 is partial. §0.3 is done, but §0.1 and §0.2 are absent: a search of the tree finds no rough-number predicate, no weighted sifted sum `S(w; d, z)` in the `p ≥ z` convention, and no Buchstab identity. Tau Ceti does have [Legendre's identity for the abstract sifted sum](https://taucetiproject.org/docs/TauCeti/NumberTheory/SelbergSieve/Legendre.html#BoundingSieve.siftedSum_eq_sum_moebius_mul_multSum) of its sieve framework, but that is a different object from the roadmap's `siftedSum`. Layers 1, 2 and 3 are untouched. The tree has no Buchstab function, no count of rough numbers in terms of `ω`, no cross-condition lemma or fundamental theorem, and no comparison families.

## The frontier

- **Sifted sums and Legendre's identity (§0.1).** What remains is to define `z`-roughness and `S(w; d, z)` for finitely supported weights, then prove linearity, monotonicity, Legendre's identity and the description of primes for `z > √x`. Everything in Layers 2 and 3 depends on this.
- **Buchstab's identity (§0.2).** The one-step and iterated identities that move the sifting level. Its only prerequisite is §0.1.
- **The Buchstab function (§1.1).** Construct `ω` by the method of steps and prove its characterisation, its values on `[1, 3]`, the delay equation and the bounds `1/2 ≤ ω ≤ 1`. It needs only Mathlib interval integrals, so it can proceed in parallel with Layer 0. Counting rough numbers (§1.2) also needs the prime number theorem with a power-of-log saving from AnalyticNumberTheoryPartI.
- **Removal of cross-conditions (§2.1).** The sine-kernel approximation and `bilinear_crossCondition` depend only on the sine integral and the Dirichlet integral that Tau Ceti already supplies. Harman's fundamental theorem (§2.2) then needs §0.1 in addition.
- **Comparison families (§3.1).** The definitions `ComparisonFamily`, `Sparse`, `TypeI` and `TypeII` could be set up now. The asymptotic comparison theorem itself waits on Layers 0 and 1 and on Brun's fundamental estimate from SieveMethodsAndPrimePatterns.
