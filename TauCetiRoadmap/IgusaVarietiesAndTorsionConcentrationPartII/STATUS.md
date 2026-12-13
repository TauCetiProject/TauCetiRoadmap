<!--tauceti-status:v1 {"roadmap":"IgusaVarietiesAndTorsionConcentrationPartII","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 8","remaining":"compact unitary data (§8.1), integral models, global 𝕋^S and 𝔪^∨ with root rule, Poincaré duality, auxiliary-pair predicate, dimension-zero data","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"4c4f465b9e869503355e4c70087f826bcdd7892bc037d75cc4abcf16f992a34b","roadmap":"IgusaVarietiesAndTorsionConcentrationPartII","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: IgusaVarietiesAndTorsionConcentrationPartII

This file documents the status of the IgusaVarietiesAndTorsionConcentrationPartII roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 8 is partial. Its Galois-theoretic input is done: strong genericity and both existence theorems for auxiliary primes (§8.8). The local Hecke algebra at a split place is now largely in place, including the inversion formula for the operators T^{(j)}. Nothing geometric has begun: the compact unitary datum, integral models and Poincaré duality are all missing, as is the global Hecke algebra 𝕋^S. Layers 9–11 are untouched.

### Named results

- **Infinitely many completely split strongly generic primes**: if one rational prime splits completely in F and a finite Galois representation is strongly generic at every prime above it, then infinitely many such primes exist, and one can be found [outside any finite set](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/DecomposedGeneric.html#MonoidHom.IsCompletelySplitStronglyGenericPrime.exists_isCompletelySplitStronglyGenericPrime_notMem). This is §8.8(a), [CS17] Remark 6.3.2 ([`infinite_setOf_isCompletelySplitStronglyGenericPrime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/DecomposedGeneric.html#MonoidHom.IsCompletelySplitStronglyGenericPrime.infinite_setOf_isCompletelySplitStronglyGenericPrime)).
- **Strongly generic primes of degree one**: strong genericity at one prime of F gives strong genericity at infinitely many primes of absolute residue degree one. This is §8.8(b) ([`infinite_setOf_isStronglyGenericPrime_degree_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/StrongGenericPrimes.html#MonoidHom.IsStronglyGenericPrime.infinite_setOf_isStronglyGenericPrime_degree_one)).
- **Genericity under duals and twists**: a representation is strongly generic at a prime exactly when its [dual](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/DualTwist.html#MonoidHom.isStronglyGenericPrime_inverseTranspose_iff) is. The same holds for its [twist by a character unramified there](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/DualTwist.html#MonoidHom.isStronglyGenericPrime_charTwist_iff). This is the Galois side of §8.5(4).
- **The Hecke involution on the operators T^{(j)}**: in the local Hecke ring of GL_n over a discrete valuation ring, [KgK] ↦ [Kg⁻¹K] sends T^{(j)} to (T^{(n)})⁻¹T^{(n−j)} for 0 ≤ j ≤ n. This is §8.5(1) at a single place ([`heckeLinearEquiv_inv_single_minusculeCoset`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/DiscreteValuationRing/Inversion.html#HeckeRing.GLn.heckeLinearEquiv_inv_single_minusculeCoset)).
- **Infinitely many decomposed generic primes**: the analogue of §8.8(a) for ordinary decomposed genericity, ACC+ Lemma 4.3.2 ([`infinite_setOf_isDecomposedGenericPrime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/DecomposedGeneric.html#MonoidHom.IsDecomposedGeneric.infinite_setOf_isDecomposedGenericPrime)).

### Notable definitions and infrastructure

- **Strong genericity at a prime** ([`IsStronglyGenericPrime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/StrongGenericPrimes.html#MonoidHom.IsStronglyGenericPrime)) is the roadmap's `IsStrongGenericAt`. It is stated for a finite Galois realization, so Chebotarev applies directly.
- **The Hecke-ring map of an anti-involution** ([`heckeLinearEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/AntiInvolution.html#HeckeAntiInvolution.heckeLinearEquiv)) reverses products. On a commutative Hecke ring it becomes an [involutive ring automorphism](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/AntiInvolution.html#HeckeAntiInvolution.heckeRingEquivOfMulComm). This is the form the API of §8.5 asks for the involution ι to take.
- **The local Hecke ring of GL_n** is [commutative](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/DiscreteValuationRing/Commutativity.html#HeckeRing.GLn.mul_comm_integralGLHeckeRing), and its central operator T^{(n)} is a [unit](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/DiscreteValuationRing/Inversion.html#HeckeRing.GLn.scalarCosetUnit). The [Hecke polynomial](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/HeckePolynomial/Basic.html#TauCeti.glnHeckePolynomial) comes with its Satake factorization. It also comes with an [identity](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/HeckePolynomial/Basic.html#TauCeti.C_coeff_zero_mul_glnHeckePolynomial_rev_mul_comp) showing how the rule Tᵢ ↦ T_{n−i}/Tₙ changes the polynomial. That identity is the algebraic core of the root rule λ ↦ q_v^{n−1}λ⁻¹.

### Roadmap coverage

Layer 8 is partial:

- **Done:** §8.8, the genericity predicate of §8.7 and its dual and twist invariance.
- **Local pieces only:** §§8.4–8.5 have commutativity, the unit T^{(n)}, the facts T^{(0)} = 1 and ι(T^{(j)}) = (T^{(n)})⁻¹T^{(n−j)}, and the Hecke polynomial.
- **Not found in the index:**
  - the global algebra 𝕋^S as a restricted tensor product over split primes;
  - the dual ideal 𝔪^∨ and the root rule modulo 𝔪;
  - part (3) of §8.5;
  - the compact unitary data of Cases 1 and 2 (§8.1);
  - integral models (§8.2);
  - the local datum at a split auxiliary prime (§8.3);
  - Poincaré duality (§8.6);
  - the auxiliary-pair predicate (§8.7);
  - the dimension-zero data (§8.9).

Layers 9, 10 and 11 are untouched. The index contains no Igusa-variety declarations, and those layers run through Igusa cohomology and the trace formula.

## The frontier

- **The global Hecke algebra and its involution (§§8.4–8.5)**: assemble 𝕋^S from the local rings, with T_{i,v} placed in the v-factor and ι acting factorwise. Then define 𝔪^∨ and the residue-field isomorphism, and derive the root rule from the existing polynomial identity. Part (3) waits on AutomorphicGaloisRepresentationsPartII AG2.7.
- **Compact unitary PEL data (§8.1)**: the datum of Cases 1 and 2, with F = F⁺𝒦, signatures and the wholly definite exception. Every later statement is phrased in terms of it.
- **The CS-auxiliary-pair predicate (§§8.3, 8.7)**: define the sets S_i through a place u of 𝒦. Then derive the existence of auxiliary pairs outside S ∪ {ℓ} from the two existence theorems above. This needs §8.1.
- **Hecke-equivariant Poincaré duality (§8.6)**: this needs the integral models of §8.2 and étale duality from EtaleDualityAndPerverseSheaves. Part (2) also needs Igusa varieties from the parent roadmap.
- **Layers 9–11**: these wait on Shin's stable Igusa trace identity, and on base change and Galois representations from EndoscopicTransferAndUnitaryTraceComparison and AutomorphicGaloisRepresentationsPartII. The README records several of these inputs as gaps.
