<!--tauceti-status:v1 {"roadmap":"ArithmeticLocallySymmetricSpacesPartII","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.3: genericity in the completed enveloping algebra and the rank lower bound for generic δ; the counting step from rank bounds is done","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"§3.1: weightRep at an embedding tuple is V_κ restricted; §§3.2–3.4: auxiliary split prime, coefficient realizations, descent","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.3's fixed-type multiplicity formula (Shapiro, Eichler–Shimura at Γ(N)); §§5.1, 5.2, 5.4–5.8","state":"partial"}],"readme_sha":"a541c6c756a4cc519c08f0edb05fc315a11404b03536bb722bd5ace17f212612","roadmap":"ArithmeticLocallySymmetricSpacesPartII","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: ArithmeticLocallySymmetricSpacesPartII

This file documents the status of the ArithmeticLocallySymmetricSpacesPartII roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except for the rank estimate for generic elements in §0.3. Most of §3.1's weight bookkeeping is in. Both group-theoretic inputs of §5.3 are now in, the amalgam presentation of SL₂(ℤ) and its H¹ dimension formula. Layers 1, 2 and 4, and every arithmetic step past §3.1, have not begun, so none of the three main theorems (Fu's local homology theorem, the sharp global bound, Bianchi sharpness) is close.

### Named results

**The dimension of H¹(SL₂(ℤ), W).** Over a field in which 6 is invertible, for a finite-dimensional W on which −1 acts trivially, dim H¹ = dim W − dim W^S − dim W^{−U} + dim W^{SL₂(ℤ)}. When −1 acts by −1, H¹ vanishes. This is §5.3's formula ([`finrank_H1_add_of_ρ_neg_one_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/GroupCohomology.html#TauCeti.ModularGroup.finrank_H1_add_of_ρ_neg_one_eq_one), [`subsingleton_H1_of_ρ_neg_one_eq_neg_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/GroupCohomology.html#TauCeti.ModularGroup.subsingleton_H1_of_ρ_neg_one_eq_neg_one)).

**SL₂(ℤ) as ℤ/4 ∗_{ℤ/2} ℤ/6.** The pushout of ℤ/4 ← ℤ/2 → ℤ/6 is isomorphic to SL₂(ℤ), with the generators going to S and −U ([`slAmalgamEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Amalgam.html#TauCeti.ModularGroup.slAmalgamEquiv)). This is the input that the previous status listed as missing.

**The saving at a missing coordinate.** For nonnegative coefficients and every x_i ≥ 1, a proper-face sum is at most (Σ c_s)·∏x_i / a whenever 0 < a ≤ x_i for all i ([`properFaceSum_le_div`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/ProperFace.html#TauCeti.properFaceSum_le_div)).

**The saving at the smallest weight.** If a ≤ κ_v at every place, then a times a proper-face sum at the embedding tuple plus one is at most 2(Σ c_s)·Δ(κ). This is the arithmetic form of the eventual Δ(κ)/min κ_v bound ([`mul_properFaceSum_embeddingTuple_add_one_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/InfinitePlace/ArchimedeanWeight.html#TauCeti.ArchimedeanWeight.mul_properFaceSum_embeddingTuple_add_one_le)).

**The Mayer–Vietoris sequence of an amalgam.** For `Monoid.PushoutI` of any family of factors over a common base, the sequence from the invariants through H¹ of the amalgam to H¹ of the base and the factors is exact ([`exact_pushoutIδ_pushoutIRes₁`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/PushoutI.html#TauCeti.groupCohomology.exact_pushoutIδ_pushoutIRes₁)).

### Notable definitions and infrastructure

- [`IsProperFaceBound`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/ProperFace.html#TauCeti.IsProperFaceBound) says that a function of the weights is controlled by proper-face coefficients at k+1. It is closed under sums, scaling and finite families, which is what lets Layer 2 produce one bound independent of both weight and degree.
- [The cyclic multiplicity bound](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CyclicMultiplicity.html#TauCeti.isProperFaceBound_finrank_linearMap_quotSpanSingleton) is the counting step of §0.3. Given rank estimates for the multiples of δ at every weight k ≥ α, it bounds the multiplicities of the cyclic quotient by the proper-face coefficients 2α_i, the coordinate strips included. What remains for §0.3 is to supply those rank estimates.
- [`weightRep`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SpecialLinearGroup/WeightRep.html#TauCeti.weightRep) is the coefficient system ⊗_σ Sym^{t_σ}(ℂ²) of a subgroup Γ ≤ SL₂(O_F). It has dimension ∏(t_σ+1), and −1 acts on it by (−1)^{Σt_σ}. It is indexed by the [embedding tuple](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/InfinitePlace/ArchimedeanWeight.html#TauCeti.ArchimedeanWeight.embeddingTuple) of an archimedean weight.

### Roadmap coverage

Layer 0 is partial. §§0.1–0.2 are done. §0.3 has its counting step, but genericity in the completed enveloping algebra and the rank lower bound for generic δ (Fu's Lemma 3.1 and Proposition 3.4) are untouched. Layer 3 is partial. §3.1 is done except for the isomorphism of `weightRep` at an embedding tuple with V_κ restricted through the archimedean embedding. §§3.2–3.4 are untouched. Layer 5 is partial. The group-theoretic part of §5.3 is done: the amalgam, its H¹ sequence, the H¹ dimension formula and its vanishing case. The fixed-type multiplicity formula itself and §§5.1, 5.2 and 5.4–5.8 are untouched. Layers 1, 2 and 4 are untouched.

## The frontier

- **The fixed-type multiplicity formula (§5.3).** The group cohomology is now complete. What remains is to pass from Γ(N) to SL₂(ℤ) by Shapiro's isomorphism with the induced coefficients, and to identify H¹_par with S_k ⊕ S̄_k as G_N-representations. That identification needs ModularSymbolsPadicLFunctions §0.7 and ModularForms §10C.
- **Rank estimates for generic δ (§0.3).** Genericity, the PBW multi-filtration of the central quotients, and the injectivity of right multiplication by δ are needed to feed the counting step that has already landed. These depend on the completed enveloping algebra and the modules W_k from LocallyAnalyticDistributionsPartII.
- **Closing §3.1.** What remains is the isomorphism of `weightRep Γ t` with the restriction of V_κ for an admissible κ. §3.2's auxiliary split prime comes next and needs no completed cohomology.
- **Multiplicity and the skew rank (§§1.1, 1.3).** These need rational completed Iwasawa homology and rank over the division ring of fractions, both from NoncommutativeAndEquivariantIwasawa. They block Layers 1–2 and the descent step §3.4.
- **The Bianchi cusp torus (§5.1).** It is independent of the p-adic lanes and draws on the parent ArithmeticLocallySymmetricSpaces.
