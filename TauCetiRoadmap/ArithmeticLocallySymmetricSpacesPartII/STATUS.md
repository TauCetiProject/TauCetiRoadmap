<!--tauceti-status:v1 {"roadmap":"ArithmeticLocallySymmetricSpacesPartII","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.3: genericity in the completed enveloping algebra and the rank lower bound for generic δ; the counting step from rank bounds is done","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"§§3.2–3.4: auxiliary split prime and neat level, coefficient realizations over E, completed-homology descent; §3.1 is done","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.3's fixed-type multiplicity formula (Shapiro, Eichler–Shimura at Γ(N)); §§5.1, 5.2, 5.4–5.8","state":"partial"}],"readme_sha":"a541c6c756a4cc519c08f0edb05fc315a11404b03536bb722bd5ace17f212612","roadmap":"ArithmeticLocallySymmetricSpacesPartII","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: ArithmeticLocallySymmetricSpacesPartII

This file documents the status of the ArithmeticLocallySymmetricSpacesPartII roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done except for the rank estimate for generic elements in §0.3. §3.1 is now complete, including the identification of the arithmetic coefficient system with V_κ restricted. Both group-theoretic inputs of §5.3 are in. Layers 1, 2 and 4 have not begun, and neither has any step of Layer 3 past §3.1, so none of the three main theorems (Fu's local homology theorem, the sharp global bound, Bianchi sharpness) is close.

### Named results

**The coefficient system as a restriction.** For a subgroup Γ ≤ SL₂(O_F) and any tuple t, `weightRep Γ t` is isomorphic to the restriction of V_t = ⊗_v ⊗_{σ↦v} Sym^{t_σ}(ℂ²), a representation of ∏_v SL₂(F_v), through the diagonal embedding. This is the last fact §3.1 asked for ([`weightRepIsoRes`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SpecialLinearGroup/ArchimedeanWeightRep.html#TauCeti.weightRepIsoRes)).

**The dimension of H¹(SL₂(ℤ), W).** Over a field in which 6 is invertible, for a finite-dimensional W on which −1 acts trivially, dim H¹ = dim W − dim W^S − dim W^{−U} + dim W^{SL₂(ℤ)}. When −1 acts by −1, H¹ vanishes ([`finrank_H1_add_of_ρ_neg_one_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/GroupCohomology.html#TauCeti.ModularGroup.finrank_H1_add_of_ρ_neg_one_eq_one), [`subsingleton_H1_of_ρ_neg_one_eq_neg_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/GroupCohomology.html#TauCeti.ModularGroup.subsingleton_H1_of_ρ_neg_one_eq_neg_one)).

**SL₂(ℤ) as ℤ/4 ∗_{ℤ/2} ℤ/6.** The pushout of ℤ/4 ← ℤ/2 → ℤ/6 is isomorphic to SL₂(ℤ), with the generators going to S and −U ([`slAmalgamEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Amalgam.html#TauCeti.ModularGroup.slAmalgamEquiv)).

**The saving at a missing coordinate.** With nonnegative coefficients and every x_i ≥ 1, a proper-face sum is at most (Σ c_s)·∏x_i / a whenever 0 < a ≤ x_i for all i ([`properFaceSum_le_div`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/ProperFace.html#TauCeti.properFaceSum_le_div)). In arithmetic form, a ≤ κ_v at every place gives a times a proper-face sum at t + 1 at most 2(Σ c_s)·Δ(κ) ([`mul_properFaceSum_embeddingTuple_add_one_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/InfinitePlace/ArchimedeanWeight.html#TauCeti.ArchimedeanWeight.mul_properFaceSum_embeddingTuple_add_one_le)).

**The Mayer–Vietoris sequence of an amalgam.** For `Monoid.PushoutI` of any family of factors over a common base, the sequence from the invariants through H¹ of the amalgam to H¹ of the base and the factors is exact ([`exact_pushoutIδ_pushoutIRes₁`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/PushoutI.html#TauCeti.groupCohomology.exact_pushoutIδ_pushoutIRes₁)).

### Notable definitions and infrastructure

- [`IsProperFaceBound`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/ProperFace.html#TauCeti.IsProperFaceBound) says that a function of the weights is controlled by proper-face coefficients at k+1. It is closed under sums, scaling and finite families, which will let Layer 2 produce one bound for all weights and degrees.
- [The cyclic multiplicity bound](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CyclicMultiplicity.html#TauCeti.isProperFaceBound_finrank_linearMap_quotSpanSingleton) is the counting step of §0.3. Given rank estimates for the multiples of δ at every weight k ≥ α, it bounds the multiplicities of the cyclic quotient by the proper-face coefficients 2α_i.
- [The extension of an embedding to the completion](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/InfinitePlace/Completion/Embedding.html#NumberField.InfinitePlace.Completion.extensionEmbeddingOf) sends K_v to ℂ for any complex embedding σ inducing v, whether or not σ is the distinguished embedding of v. It is the unique continuous extension, and through it SL₂(F_v) acts on each factor of V_t.

### Roadmap coverage

Layer 0 is partial. §§0.1–0.2 are done, and §0.3 has its counting step. Genericity in the completed enveloping algebra and the rank lower bound for generic δ (Fu's Lemma 3.1 and Proposition 3.4) are untouched. Layer 3 is partial. §3.1 is done, and §§3.2–3.4 are untouched. Layer 5 is partial. The group-theoretic part of §5.3 is done: the amalgam, its H¹ sequence, the H¹ dimension formula and its vanishing case. The fixed-type multiplicity formula itself and §§5.1, 5.2 and 5.4–5.8 are untouched. Layers 1, 2 and 4 are untouched.

## The frontier

- **The auxiliary prime and neat level (§3.2).** Nothing has landed for choosing an odd prime split in the normal closure, or for refining a fixed level to a neat G·K^p. A Chebotarev-style [auxiliary prime](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/AuxiliaryPrime.html#NumberField.exists_auxiliaryPrime) exists in the tree, but it has not been connected to this construction. It needs no completed cohomology.
- **The fixed-type multiplicity formula (§5.3).** The group cohomology of SL₂(ℤ) is done. What remains is to pass from Γ(N) to SL₂(ℤ) by Shapiro's isomorphism with induced coefficients, and to identify H¹_par with S_k ⊕ S̄_k as G_N-representations. That identification needs ModularSymbolsPadicLFunctions §0.7 and ModularForms §10C.
- **Rank estimates for generic δ (§0.3).** The counting step is waiting on genericity, the PBW multi-filtration of the central quotients, and injectivity of right multiplication by δ. These depend on the completed enveloping algebra and the modules W_k from LocallyAnalyticDistributionsPartII.
- **Coefficient realizations (§3.3).** Now that the complex side of §3.1 is done, what remains is the E-rational representation ⊗_σ Sym^{t_σ}(E²) and its comparison with the complex and p-adic realizations. This depends on §3.2.
- **Multiplicity and the skew rank (§§1.1, 1.3).** These need rational completed Iwasawa homology and rank over the division ring of fractions, both from NoncommutativeAndEquivariantIwasawa. They block Layers 1–2 and the descent step §3.4.
