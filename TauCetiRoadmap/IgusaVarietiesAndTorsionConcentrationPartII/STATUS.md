<!--tauceti-status:v1 {"roadmap":"IgusaVarietiesAndTorsionConcentrationPartII","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c","ts":"2026-12-14T11:04:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 8","remaining":"compact unitary datum (§8.1), integral models, §8.3 local datum, global 𝕋^S and 𝔪^∨ with root rule, Poincaré duality, auxiliary-pair predicate, §8.9","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"66e084747a875a8249f8b8ecbcbe3b1e4819174fb11fa53c34ff5d3b19ad0b14","roadmap":"IgusaVarietiesAndTorsionConcentrationPartII","to_sha":"36c3a6a1a733119b5df3dc6028e26d69ecca6a8c"}-->
# Status: IgusaVarietiesAndTorsionConcentrationPartII

This file documents the status of the IgusaVarietiesAndTorsionConcentrationPartII roadmap up until `36c3a6a` (2026-12-14T11:04:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 8 is partial. Its Galois-theoretic input is done: strong genericity and both existence theorems for auxiliary primes (§8.8). The local Hecke ring at a split place is largely in place, and so is the combinatorics of signatures and their dimension. Nothing geometric has begun, and the global Hecke algebra 𝕋^S is missing. Layers 9–11 are untouched.

### Named results

- **Infinitely many completely split strongly generic primes**: if one rational prime splits completely in F and a finite Galois representation is strongly generic at every prime above it, then infinitely many such primes exist, and one can be found [outside any finite set](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/DecomposedGeneric.html#MonoidHom.IsCompletelySplitStronglyGenericPrime.exists_isCompletelySplitStronglyGenericPrime_notMem). This is §8.8(a), [CS17] Remark 6.3.2 ([`infinite_setOf_isCompletelySplitStronglyGenericPrime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/DecomposedGeneric.html#MonoidHom.IsCompletelySplitStronglyGenericPrime.infinite_setOf_isCompletelySplitStronglyGenericPrime)).
- **Strongly generic primes of degree one**: strong genericity at one prime of F gives strong genericity at infinitely many primes of absolute residue degree one. This is §8.8(b) ([`infinite_setOf_isStronglyGenericPrime_degree_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/StrongGenericPrimes.html#MonoidHom.IsStronglyGenericPrime.infinite_setOf_isStronglyGenericPrime_degree_one)).
- **Genericity under duals and twists**: a representation is strongly generic at a prime exactly when its [dual](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/DualTwist.html#MonoidHom.isStronglyGenericPrime_inverseTranspose_iff) is. The same holds for its [twist by a character unramified there](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/DualTwist.html#MonoidHom.isStronglyGenericPrime_charTwist_iff). This is the Galois side of §8.5(4).
- **The Hecke involution on the operators T^{(j)}**: in the local Hecke ring of GL_n over a discrete valuation ring, [KgK] ↦ [Kg⁻¹K] sends T^{(j)} to (T^{(n)})⁻¹T^{(n−j)} for 0 ≤ j ≤ n. This is §8.5(1) at a single place ([`heckeLinearEquiv_inv_single_minusculeCoset`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/DiscreteValuationRing/Inversion.html#HeckeRing.GLn.heckeLinearEquiv_inv_single_minusculeCoset)).
- **The dimension does not depend on the CM type**: for a signature (p_τ, p_{τc}), the sum Σ_{τ∈Φ} p_τq_τ is the same for every CM type Φ ([`signatureDim_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Signature.html#TauCeti.CMType.signatureDim_eq)). It vanishes exactly for signatures definite everywhere, and it bounds the averaged Newton pairing with 2ρ, with [equality exactly at the Hodge bound](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMType/Signature.html#TauCeti.CMType.sum_twoRhoPairing_eq_signatureDim_iff).

### Notable definitions and infrastructure

- **Strong genericity at a prime** ([`IsStronglyGenericPrime`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/StrongGenericPrimes.html#MonoidHom.IsStronglyGenericPrime)) is the roadmap's `IsStrongGenericAt`.
- **The Hecke-ring map of an anti-involution** ([`heckeLinearEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/AntiInvolution.html#HeckeAntiInvolution.heckeLinearEquiv)) reverses products. On a commutative Hecke ring it becomes an [involutive ring automorphism](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/AntiInvolution.html#HeckeAntiInvolution.heckeRingEquivOfMulComm).
- **The local Hecke ring of GL_n** is [commutative](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/DiscreteValuationRing/Commutativity.html#HeckeRing.GLn.mul_comm_integralGLHeckeRing), and its central operator T^{(n)} is a [unit](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/DiscreteValuationRing/Inversion.html#HeckeRing.GLn.scalarCosetUnit). The [Hecke polynomial](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/HeckePolynomial/Basic.html#TauCeti.glnHeckePolynomial) has its Satake factorization and an [identity](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/HeckePolynomial/Basic.html#TauCeti.C_coeff_zero_mul_glnHeckePolynomial_rev_mul_comp) for the rule Tᵢ ↦ T_{n−i}/Tₙ, the algebraic core of the root rule λ ↦ q_v^{n−1}λ⁻¹.

### Roadmap coverage

Layer 8 is partial:

- **Done:** §8.8; the genericity predicate of §8.7 with its dual and twist invariance; the decomposed-generic analogue, ACC+ Lemma 4.3.2.
- **Pieces only:**
  - §8.1 has the signature dimension, its independence of Φ, its vanishing criterion and the identity d = ⟨2ρ, μ⟩ in coordinates, but no datum carrying them.
  - §§8.4–8.5 have the local facts: commutativity, the unit T^{(n)}, T^{(0)} = 1, ι(T^{(j)}) = (T^{(n)})⁻¹T^{(n−j)} and the Hecke polynomial.
- **Not found in the index:**
  - the compact unitary data of Cases 1 and 2 and the SV3 criterion (§8.1);
  - integral models (§8.2);
  - the local datum and Kottwitz-set decomposition at a split auxiliary prime (§8.3);
  - the global algebra 𝕋^S, the dual ideal 𝔪^∨ and the root rule modulo 𝔪, and part (3) of §8.5;
  - Poincaré duality (§8.6), the auxiliary-pair predicate (§8.7) and the dimension-zero data (§8.9).

Layers 9, 10 and 11 are untouched. The index contains no Igusa-variety declarations and no Kottwitz set B(G, μ⁻¹), on which those layers run.

## The frontier

- **Compact unitary PEL data (§8.1)**: the datum of Cases 1 and 2, with F = F⁺𝒦 and the wholly definite exception. The signature combinatorics are ready to attach to it, and every later statement uses it.
- **The global Hecke algebra and its involution (§§8.4–8.5)**: assemble 𝕋^S from the local rings, with T_{i,v} in the v-factor and ι acting factorwise. Then define 𝔪^∨ and derive the root rule from the existing polynomial identity. Part (3) waits on AutomorphicGaloisRepresentationsPartII AG2.7.
- **The CS-auxiliary-pair predicate (§§8.3, 8.7)**: define the sets S_i through a place u of 𝒦. Existence outside S ∪ {ℓ} then follows from §8.8. This needs §8.1.
- **Hecke-equivariant Poincaré duality (§8.6)**: this needs the integral models of §8.2 and étale duality from EtaleDualityAndPerverseSheaves. Part (2) also needs Igusa varieties from the parent roadmap.
- **Layers 9–11**: these wait on Shin's stable Igusa trace identity, and on base change and Galois representations from EndoscopicTransferAndUnitaryTraceComparison and AutomorphicGaloisRepresentationsPartII.
