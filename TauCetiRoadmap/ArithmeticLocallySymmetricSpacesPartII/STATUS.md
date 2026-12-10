<!--tauceti-status:v1 {"roadmap":"ArithmeticLocallySymmetricSpacesPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.3: the multiplicity bound for generic cyclic quotients of the completed enveloping algebra","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"§3.1: weightRep at an embedding tuple is V_κ restricted; §§3.2–3.4: auxiliary split prime, coefficient realizations, descent","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"SL₂(ℤ) ≅ ℤ/4 ∗_{ℤ/2} ℤ/6 and the fixed-type formula of §5.3; §§5.1, 5.2, 5.4–5.8","state":"partial"}],"readme_sha":"9ea289b0fb3acb8ca6702d95c4c04b6144e3074c8bc39cfd5bddd9826565d06e","roadmap":"ArithmeticLocallySymmetricSpacesPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: ArithmeticLocallySymmetricSpacesPartII

This file documents the status of the ArithmeticLocallySymmetricSpacesPartII roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The elementary half of Layer 0 is done: the proper-face error calculus and the saving at a missing coordinate. Most of the weight bookkeeping of §3.1 has landed, along with the amalgam Mayer–Vietoris sequence that §5.3 needs. The completed-enveloping-algebra bound of §0.3, all of Layers 1, 2 and 4, and every arithmetic step past §3.1 have not begun, so none of the three main theorems (Fu's local homology theorem, the sharp global bound, Bianchi sharpness) is close.

### Named results

**The saving at a missing coordinate.** For nonnegative coefficients and every x_i ≥ 1, a proper-face sum is at most (Σ c_s)·∏x_i / a whenever 0 < a ≤ x_i for all i ([`properFaceSum_le_div`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/ProperFace.html#TauCeti.properFaceSum_le_div)).

**The saving at the smallest weight.** For an archimedean weight κ with embedding tuple t and any a ≤ κ_v at every place, a times a proper-face sum at t + 1 is at most 2(Σ c_s)·Δ(κ). This is the arithmetic form that the global bound Δ(κ)/min κ_v will use ([`mul_properFaceSum_embeddingTuple_add_one_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/InfinitePlace/ArchimedeanWeight.html#TauCeti.ArchimedeanWeight.mul_properFaceSum_embeddingTuple_add_one_le)).

**The diagonal degree drop.** At parallel arguments (t, …, t) with t ≥ 1, a proper-face sum is at most (Σ c_s)·t^(m−1), one power below the full product ([`properFaceSum_const_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/ProperFace.html#TauCeti.properFaceSum_const_le)).

**The Mayer–Vietoris sequence of an amalgam.** For `Monoid.PushoutI` of any family of factors over a common base, the sequence from invariants through H¹ of the amalgam to H¹ of the base and the factors is exact ([`exact_pushoutIδ_pushoutIRes₁`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/PushoutI.html#TauCeti.groupCohomology.exact_pushoutIδ_pushoutIRes₁)).

**The dimension of H¹ of an amalgam.** Over a field, with finitely many factors (at least one) whose own H¹ vanishes, dim H¹(G, A) is determined by the dimensions of the invariants of A under G, the base and each factor ([`finrank_H1_pushoutI_add`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/PushoutI.html#TauCeti.groupCohomology.finrank_H1_pushoutI_add)). This is the formula behind §5.3's count dim W − dim W^{ℤ/4} − dim W^{ℤ/6} + dim W^{SL₂(ℤ)}.

### Notable definitions and infrastructure

- [`IsProperFaceBound`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/ProperFace.html#TauCeti.IsProperFaceBound) says that a function of weights e is controlled by coefficients c when |e(k)| ≤ B_c(k+1). It is closed under sums, nonnegative scaling and finite families, which is what lets Layer 2 produce one bound independent of both weight and degree.
- [`ArchimedeanWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/InfinitePlace/ArchimedeanWeight.html#TauCeti.ArchimedeanWeight), with its [embedding tuple](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/InfinitePlace/ArchimedeanWeight.html#TauCeti.ArchimedeanWeight.embeddingTuple), keeps the place tuple κ separate from the per-embedding exponents t. Here D(t+1) ≤ Δ(κ) and every t_σ + 1 is at least κ_v/2, which is exactly what is needed to turn Layer 0's savings into statements about weights.
- [`weightRep`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SpecialLinearGroup/WeightRep.html#TauCeti.weightRep) is the coefficient system ⊗_σ Sym^{t_σ}(ℂ²) of a subgroup Γ ≤ SL₂(O_F), defined for every tuple t. It has dimension ∏(t_σ+1), and −1 acts on it by (−1)^{Σ t_σ}. It is the coefficient module in which the ordinary-cohomology headlines of §4.2 and §5.8 are stated.

### Roadmap coverage

Layer 0 is partial: §§0.1–0.2 are done and §0.3 (generic cyclic quotients of Û) is untouched. Layer 3 is partial. §3.1 is done except for the isomorphism of `weightRep` at an embedding tuple with V_κ restricted through the archimedean embedding, and §§3.2–3.4 (the auxiliary split prime, coefficient realizations, completed-homology descent) are untouched. Layer 5 is partial only in the sense that the amalgam cohomology sequence, one of the two group-theoretic inputs of §5.3, is proved. The SL₂(ℤ) amalgam, the fixed-type formula and §§5.1, 5.2 and 5.4–5.8 are untouched. Layers 1, 2 and 4 are untouched, and the `Suggested.lean` statements remain open.

## The frontier

- **SL₂(ℤ) as ℤ/4 ∗_{ℤ/2} ℤ/6 (§5.3).** This is the remaining group-theoretic input. It needs the tree-action structure theorem and its identification with `Monoid.PushoutI` from FreeGroupsAndLimitGroups §§4.5 and 4.8. With it, the H¹ dimension formula specialises to SL₂(ℤ) once H¹ of the finite cyclic factors is shown to vanish over ℂ.
- **Closing §3.1.** What remains is the isomorphism of `weightRep Γ t` with the restriction of V_κ for an admissible κ. After that comes §3.2's auxiliary split prime for a fixed level, which needs no completed cohomology.
- **Generic cyclic quotients (§0.3).** This is the bound dim Hom_Û(Û/Ûδ, W_k) ≤ 2 Σ_i α_i ∏_{j≠i}(k_j+1) for generic δ. It needs the completed enveloping algebra and the modules W_k from LocallyAnalyticDistributionsPartII.
- **Multiplicity and the skew rank (§§1.1, 1.3).** These need rational completed Iwasawa homology and rank over the division ring of fractions, both assigned to NoncommutativeAndEquivariantIwasawa. They block Layers 1–2 and the descent step §3.4.
- **The Bianchi cusp torus (§5.1).** This is independent of the p-adic lanes and draws on the parent ArithmeticLocallySymmetricSpaces.
