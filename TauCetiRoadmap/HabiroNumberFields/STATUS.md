<!--tauceti-status:v1 {"roadmap":"HabiroNumberFields","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"finite Chern map and injectivity, eigenclass lifting, S-unit representatives, χ⁻¹ unit eigenrank mod p, the unit theorem; §0.5's Picard application","state":"partial"},{"id":"Layer 1","remaining":"Kummer values: P(∞), symbol extension, odd-order boundary; the finite regulator onward (§§1.5–1.15)","state":"partial"},{"id":"Layer 2","remaining":"root-moving Frobenius, restriction away from γ, weighted jets, rational isomorphism (§2.9), components and idempotents, abelian scalar embedding","state":"partial"},{"id":"Layer 3","remaining":"local sections, local rank-one freeness, effective descent and the global indexed lines","state":"untouched"}],"readme_sha":"d6ecf3708c1dcbb25c900794cce1c2afe553f8c5f9032d2da575d0df990247f1","roadmap":"HabiroNumberFields","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: HabiroNumberFields

This file documents the status of the HabiroNumberFields roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the roadmap's central objects now exist. The KMS identity is proved, which completes §§1.1–1.3 of Layer 1, and the arithmetic Habiro ring of a number field is defined, together with its local p-adic theory (§§2.1–2.7 in substance). Kummer values are mostly in place, but the finite regulator and everything after it are not. Layer 0 has only elementary pieces, and Layer 3 has not begun.

### Named results

- **The Kashaev–Mangazeev–Stroganov identity** — for a primitive n-th root of unity in a field, on the hypersurface (1 − yⁿ)zⁿ = 1 − xⁿ, f(x,y|z)ⁿ D(1/x) D(ζy) D(ζ/z) = (ζy)^(n(n−1)/2) D(1) D(ζy/x) D(x/(yz)). This is the finite five-term input the regulator of §1.5 needs. ([`IsPrimitiveRoot.kms`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/CyclicDilog/KMS.html#IsPrimitiveRoot.kms))
- **Radial asymptotics of the q-Pochhammer product at a root of unity** — at q = ζe^(−ε/n), (x; q)_∞^(−n) divided by D_ζ(x)(1 − xⁿ)^(−n/2) exp(Li₂(xⁿ)/ε) tends to 1 uniformly on compact subsets of the cut domain. ([`tendstoUniformlyOn_tprod_one_sub_mul_pow_zpow_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/QPochhammer/RadialAsymptotic.html#IsPrimitiveRoot.tendstoUniformlyOn_tprod_one_sub_mul_pow_zpow_neg))
- **The prime-to-p Taylor splitting** — over a p-adically complete ring, Taylor expansion identifies the cyclotomic completion with the product of A_m⟦x⟧ over orders m prime to p. The [all-order image](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/PrimeToP.html#TauCeti.CycloCompletion.exists_forall_taylorAt_eq_iff_cyclotomicReexpand) consists exactly of the families compatible under re-expansion. ([`primeToPTaylorEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/PrimeToP.html#TauCeti.CycloCompletion.primeToPTaylorEquiv))
- **Odd characters in the units** — for L/F Galois and an odd nontrivial character, the multiplicity in k ⊗ O_Lˣ is r₂(F). This is the first half of §0.8. ([`finrank_charEigenspace_units_eq_nrComplexPlaces`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Units/CharacterMultiplicity.html#TauCeti.NumberField.Units.finrank_charEigenspace_units_eq_nrComplexPlaces))
- **The inversion law of Kummer values** — P_ζ(x)P_ζ(x⁻¹) is the class of x^(−n(n−1)/2), which is trivial at odd orders. ([`kummerValue_mul_kummerValue_inv`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/CyclicDilog/KummerValue.html#TauCeti.kummerValue_mul_kummerValue_inv))

### Notable definitions and infrastructure

- **The Habiro ring of a number field.** [`NumberField.habiroRing`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/HabiroRing.html#NumberField.habiroRing) is the [arithmetic Habiro ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/HabiroRing.html#TauCeti.arithmeticHabiroRing) of O_K[1/Δ]. Its elements are families in ∏ A_m(R)⟦x⟧ whose re-expansion along each edge m → pm is the Frobenius twist of the next component. It is functorial in the coefficients, and the classical Habiro ring maps into it by Taylor expansion. This is the ring on which Layer 3's lines are to live.
- **Untwisting and local reconstruction.** For a bijective Frobenius, the [families glued along φ](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/PadicHabiroRing.html#TauCeti.padicHabiroRing) are [recovered from their prime-to-p components](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/PadicHabiroRing.html#TauCeti.padicHabiroRing.toLocalEquiv). Membership in the global ring is equivalent to [untwisted gluing at every prime](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/HabiroRing.html#TauCeti.mem_arithmeticHabiroRing_iff_padicTwist_mem_padicHabiroRing). This is §2.5, and the local product used for sections.
- **Kummer values.** [`TauCeti.kummerValue`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/CyclicDilog/KummerValue.html#TauCeti.kummerValue) is the class of D_ζ(x)/D_ζ(1) modulo n-th powers. It is independent of the root and transforms by the inverse cyclotomic character, so it is ready to descend to the finite regulator.

### Roadmap coverage

- **Layer 0** is partial. §0.5's torsion-kernel criterion is done, and in §0.8 so is the unit multiplicity r₂(F). Not yet done are the χ⁻¹ eigenrank modulo p, the Picard application of §0.5, and §§0.1–0.4, 0.6–0.7 and 0.9. The tree has no finite Chern map and no eigenclass lifting.
- **Layer 1** is partial. §§1.1–1.3 are done. §1.4 lacks P(∞), the extension to formal symbols and the odd-order connecting obstruction. §§1.5–1.15 are untouched.
- **Layer 2** is partial. §2.1, the completed Frobenius of §2.2, and §§2.3–2.6 are done. §2.7 is done over p-adically complete coefficients. Still missing are: the second, root-moving Frobenius of §2.2; §2.4's restriction away from γ and the individual-root description; the weighted jets of §2.8; the rational isomorphism of §2.9; the component decomposition of §2.10; and the abelian scalar embedding of §2.11.
- **Layer 3** is untouched.

## The frontier

- **The rational Habiro ring (§2.9).** The Taylor map [`ofCycloCompletion`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/HabiroRing.html#TauCeti.arithmeticHabiroRing.ofCycloCompletion) exists, but for K = ℚ it still has to be shown to be injective with image the glued families. That needs the weighted jets of §2.8 and the integral Taylor-lattice detector from HabiroCyclotomicCompletions.
- **The finite regulator (§§1.4–1.5).** With KMS proved, the five-term relation is within reach. First, P(∞) = D(1), the multiplicative extension to projective symbols and kummerValue_boundary at odd orders have to be finished.
- **Constants, components and abelian coefficients (§§2.10–2.11).** Constant families are characterized only as those [fixed by every completed Frobenius](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/HabiroRing.html#TauCeti.algebraMap_mem_arithmeticHabiroRing_iff). The ℤ[1/Δ] criterion needs Chebotarev. The Δ-primary component splitting and the inverse-Artin scalar embedding have not been started.
- **Units modulo p (§0.8).** The χ⁻¹ eigenrank of units modulo p still has to be derived from the complex multiplicity, with its torsion correction at p = 3.
- **Local sections (Layer 3).** The local product ring and untwisting now exist. The half-shifted Pochhammer sections, Dwork integrality and local rank-one freeness need the normalized p-adic regulator and Coleman suppliers.
