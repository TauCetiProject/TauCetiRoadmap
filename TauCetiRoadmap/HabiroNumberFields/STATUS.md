<!--tauceti-status:v1 {"roadmap":"HabiroNumberFields","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"finite Chern map and injectivity, eigenclass lifting, S-unit representatives, the unit side of §0.8 and the unit theorem; §0.5's Picard application","state":"partial"},{"id":"Layer 1","remaining":"KMS: Pochhammer asymptotic, Gaussian/product limits, integral descent, the identity; Kummer boundary; finite regulator onward (§§1.5–1.15)","state":"partial"},{"id":"Layer 2","remaining":"coefficient algebras with Frobenius, convergent re-expansion, Frobenius-twisted gluing and the ring H_R (§§2.2–2.11)","state":"partial"},{"id":"Layer 3","remaining":"local sections, local rank-one freeness, effective descent and the global indexed lines","state":"untouched"}],"readme_sha":"d6ecf3708c1dcbb25c900794cce1c2afe553f8c5f9032d2da575d0df990247f1","roadmap":"HabiroNumberFields","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: HabiroNumberFields

This file documents the status of the HabiroNumberFields roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is the most advanced. Its elementary theory is done: the cyclic dilogarithm, the cyclic hypergeometric sum and most of the Kummer values. For the KMS identity, the complex dilogarithm identity and the algebraic density step are in place, but the identity itself is not proved. Layer 2 has only its first section, Layer 0 has two elementary pieces, and Layer 3 has not begun.

### Named results

- **The KMS dilogarithm identity** — on the hypersurface (1 − Y)Z = 1 − X, the eight-term combination −Li₂(X/(YZ)) + Li₂(YZ) + Li₂(1/(YZ)) + Li₂(X/Y) + Li₂(1) − Li₂(X) − Li₂(1/Y) − Li₂(Z) vanishes with principal branches. It holds wherever the Abel coordinates satisfy |x| + |y| < 1, so in particular [near the analytic centre](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/KMS.html#TauCeti.Polylog.eventually_polylog_two_kms). ([`polylog_two_kms`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/KMS.html#TauCeti.Polylog.polylog_two_kms))
- **Density on the KMS hypersurface** — the relation xⁿ − 1 + zⁿ − yⁿzⁿ is [prime over any domain in which n ≠ 0](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/KMSHypersurface.html#TauCeti.prime_kmsRelation). A complex polynomial vanishing on the hypersurface near one of its points is divisible by it, so one analytic neighbourhood suffices. ([`kmsRelation_dvd_of_eventually_eval_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/MvPolynomial/KMSHypersurface.html#TauCeti.kmsRelation_dvd_of_eventually_eval_eq_zero))
- **The inversion law of Kummer values** — for a primitive ζ and a unit x with xⁿ ≠ 1, P_ζ(x)P_ζ(x⁻¹) is the class of x^(−n(n−1)/2). The product is [trivial at odd orders](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/CyclicDilog/KummerValue.html#TauCeti.kummerValue_mul_kummerValue_inv_of_odd) and has square one at every order. ([`kummerValue_mul_kummerValue_inv`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/CyclicDilog/KummerValue.html#TauCeti.kummerValue_mul_kummerValue_inv))
- **Quasi-periodicity of the cyclic dilogarithm** — for a primitive n-th root of unity ζ in a domain, (1 − xⁿ)^s D_ζ(ζ^s x) = D_ζ(x)(∏_{k<s}(1 − ζ^k x))ⁿ. ([`cyclicDilog_quasiPeriodicity`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/CyclicDilog.html#TauCeti.cyclicDilog_quasiPeriodicity))
- **The value of the cyclic dilogarithm at one** — D_ζ(1)^24 = n^(12n). ([`cyclicDilog_one_pow_twentyFour`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/CyclicDilog.html#TauCeti.cyclicDilog_one_pow_twentyFour))

### Notable definitions and infrastructure

- **The integral cyclic dilogarithm.** [`TauCeti.cyclicDilog`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/CyclicDilog.html#TauCeti.cyclicDilog) is defined over any commutative ring. It has a polynomial realization and an [inversion law](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/CyclicDilog/Basic.html#TauCeti.cyclicDilog_mul_cyclicDilog_inv). With the [cyclic hypergeometric sum](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/QPochhammer/CyclicHypergeom.html#TauCeti.cyclicHypergeom), it gives the finite side of KMS.
- **Kummer values.** [`TauCeti.kummerValue`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/CyclicDilog/KummerValue.html#TauCeti.kummerValue) is the class of D_ζ(x)/D_ζ(1) modulo n-th powers in a field. It is independent of the chosen root once 1 − X is an n-th power, fixed by the Kummer action, acted on through the [inverse cyclotomic character](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/CyclicDilog/KummerValue.html#TauCeti.powerClassMap_kummerValue_eq_pow), and natural in field maps.
- **Compatible roots and cyclotomic transitions.** [`IsCompatiblePrimitiveRoots`](https://taucetiproject.org/docs/TauCeti/RingTheory/RootsOfUnity/CompatibleRoots.html#TauCeti.IsCompatiblePrimitiveRoots) comes with [transition maps](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Transition.html#TauCeti.cyclotomicTransition) B[X]/Φ_m → B[X]/Φ_n. Frobenius-twisted gluing in Layer 2 will start from these.

### Roadmap coverage

**Layer 0** is partial:

- In §0.5, the [torsion-kernel criterion](https://taucetiproject.org/docs/TauCeti/RingTheory/Finiteness/Nakayama/Endomorphism.html#Module.End.disjoint_ker_torsionBy_of_codisjoint_range) is done, but its Picard application is not.
- In §0.8, the [odd-character multiplicity r₂(F) in the permutation module of infinite places](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/InfinitePlace/CharacterMultiplicity.html#TauCeti.finrank_charEigenspace_ofMulAction_infinitePlace_eq_nrComplexPlaces) is done. Transferring it to units, and the χ⁻¹ eigenrank modulo p, are not.
- §§0.1–0.4, §§0.6–0.7 and the unit theorem of §0.9 are untouched: the tree has no finite Chern map and no eigenclass lifting.

**Layer 1** is partial:

- §§1.1–1.2 are done.
- In §1.3, the dilogarithm identity, Landen's identity and the density target are done. Still missing are the root-of-unity Pochhammer asymptotic, the Gaussian and product limits, integral torsion-freeness and the field identity `kms`.
- §1.4 is done except for P(∞), the extension to formal symbols and the connecting obstruction.
- §§1.5–1.15, from the finite regulator onwards, are untouched.

**Layer 2** is partial. §2.1 is done and §§2.2–2.11 are untouched.

**Layer 3** is untouched.

## The frontier

- **Integral descent for KMS (§1.3).** The integral coordinate algebra over ℤ[t]/Φ_n still needs to be shown torsion-free, using the monic x-equation. After that comes specialization to every field in which n is invertible. It is independent of the analytic work.
- **The analytic half of KMS (§1.3).** Three pieces remain. The first is the radial asymptotic (x; q)_∞^(−n) ~ D_ζ(x)(1 − xⁿ)^(−n/2) exp(Li₂(xⁿ)/ε) at q = ζe^(−ε/n). The second is the Gaussian limit with uniform tails, together with the product limit. The third is the phase comparison. Ramanujan summation and the eta multiplier come from QSeriesPartitionsAndMockModularForms.
- **Finishing Kummer values (§1.4).** What remains is P(∞) = D(1), the multiplicative extension to the free projective-symbol group, and kummerValue_boundary at odd orders. The finite regulator of §1.5 also needs the KMS identity for its five-term relation.
- **Units in §0.8.** The permutation-module multiplicity has to be carried over to ℂ ⊗ O_Lˣ through the logarithmic embedding. Then comes the χ⁻¹ eigenrank of units modulo p, with its torsion correction at p = 3.
- **Coefficient algebras and Frobenius (§2.2).** The full cyclotomic algebras A_m(R) with their two Frobenius actions come next, then convergent re-expansion (§2.3). Both depend on QWittVectors and HabiroCyclotomicCompletions.
