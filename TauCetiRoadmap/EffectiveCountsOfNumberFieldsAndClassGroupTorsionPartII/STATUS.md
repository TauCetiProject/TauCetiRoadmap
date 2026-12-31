<!--tauceti-status:v1 {"roadmap":"EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 7","remaining":"derivative minors, the arithmetic derivation, slow sets of dual numbers, admissible minor sets and the bounds 7.12–7.14","state":"untouched"},{"id":"Layer 8","remaining":"the point of derivative minors and integrality of the derivation (8.2), rigidity (8.3), the conditional count of rigid points (8.4)","state":"partial"},{"id":"Layer 9","state":"done"},{"id":"Layer 10","remaining":"the root-discriminant bound 10.1, the l-th root ramification 10.2, the 2^[L:k] bound on intermediate fields 10.3","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"8c68b2fd787fc54236c290708d53093a3b5cd085ce06f6f6f3c7f0001d3c83b4","roadmap":"EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII

This file documents the status of the EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 9 is done: a relative minimum of small height generates the field. In Layer 8 only the definition and basic properties of relative minima (8.1) are in place. Layers 7, 10, 11, 12 and 13 have not begun, so none of the conditional counts or torsion bounds is formalised yet.

### Named results

- **The generating relative minimum (9.1)** — if k is a subfield of a number field K of degree n, φ an embedding defining an infinite place w₀, and φ(k) ⊄ ℝ unless w₀ is real, then K = k(α) for a relative minimum α with h(α) ≤ 1 + log |D_K|/(2n). This is one of the README's headline statements: [`exists_isRelativeMinimum_adjoin_eq_top_absLogHeight_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RelativeMinimum.html#TauCeti.NumberField.exists_isRelativeMinimum_adjoin_eq_top_absLogHeight_le).
- **The generating relative minimum over ℚ(i)** — a field containing √−1 is ℚ(i, α) for a relative minimum α with h(α) ≤ 8(1 + log n) + log |D_K|/n + 1. Layer 11.1 will use this form: [`exists_isRelativeMinimum_adjoin_pair_eq_top_absLogHeight_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RelativeMinimum.html#TauCeti.NumberField.exists_isRelativeMinimum_adjoin_pair_eq_top_absLogHeight_le).
- **Minkowski's theorem for one algebraic integer** — if a product of radii at the infinite places exceeds √|D_K|, some nonzero algebraic integer lies strictly inside the box at every place: [`exists_ne_zero_forall_infinitePlace_lt_of_sqrt_abs_discr_lt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CanonicalEmbedding/SmallInteger.html#TauCeti.NumberField.exists_ne_zero_forall_infinitePlace_lt_of_sqrt_abs_discr_lt).

### Notable definitions and infrastructure

- **Relative minima** — [`IsRelativeMinimum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RelativeMinimum.html#TauCeti.NumberField.IsRelativeMinimum) defines a nonzero algebraic integer with nothing but 0 strictly below it at every infinite place. Its API covers all three clauses of 8.1: units are relative minima, the property is preserved by roots of unity and field isomorphisms, and the relative minima of ℚ are ±1 ([`isRelativeMinimum_rat_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RelativeMinimum.html#TauCeti.NumberField.isRelativeMinimum_rat_iff)). Every nonzero integer also lies above one ([`exists_isRelativeMinimum_forall_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RelativeMinimum.html#TauCeti.NumberField.exists_isRelativeMinimum_forall_le)). This is the object whose rigidity Layer 8.3 has to prove.
- **A primitive element from a dominant place** — [`adjoin_simple_eq_top_of_forall_infinitePlace_lt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/InfinitePlace/PrimitiveElement.html#TauCeti.NumberField.adjoin_simple_eq_top_of_forall_infinitePlace_lt) is the generation step of 9.1, taken out as a standalone result.
- **Height concentrated at one place** — [`absLogHeight₁_eq_of_forall_le_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/SInteger.html#NumberField.absLogHeight₁_eq_of_forall_le_one) computes the height of an algebraic integer that is at most 1 at every infinite place but one.

### Roadmap coverage

Layer 9 is done. Layer 8 is partial: 8.1 is done, but the point of derivative minors and the integrality of the arithmetic derivation (8.2), the rigidity of that point for a relative minimum (8.3) and the conditional count of rigid points (8.4) are not there. A search of the tree finds nothing for Layer 7: no minor sets, derivative minors, arithmetic derivation or slow sets of dual numbers. Layer 10 has not begun either. The prerequisites the README names are present: the root discriminant through the different, the wild bound on the different, and the ramification of a radical of a v-unit. The three statements themselves are absent: the root-discriminant bound 10.1, the l-th root form 10.2 with order divisible by l, and the 2^[L:k] count of intermediate fields 10.3. Nothing of Layers 11–13 (the counted sets U(d, m), the constant A(d, n), the index condition, the torsion bounds) is in the tree.

## The frontier

- **Layer 10, the root-discriminant bound (10.1)** — independent of 𝒮 and of Layer 7. The different formula [`rootDiscr_eq_mul_rpow_absNorm_differentIdeal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/Tower.html#TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal) and the wild bound are in the tree. What remains is the tame and wild bookkeeping and the form over ℚ.
- **Layer 10, l-th roots and intermediate fields (10.2, 10.3)** — 10.2 has to extend the existing v-unit case to radicands whose order is divisible by l, and to state the form over ℚ. 10.3 is a Galois-correspondence count of intermediate fields, with no further prerequisites.
- **Layer 7, derivative minors and the arithmetic derivation** — the whole layer is still to do, from the definition 7.1 through the admissible minor sets (7.11) and the place-by-place bounds (7.12–7.14). Layer 8.2–8.4 and everything in Layers 11–13 depend on it.
- **Layer 8.3, rigidity of the point of a relative minimum** — relative minima are ready. This step waits on 7.12–7.14 and on 8.2.
- **Layer 12, the unconditional reductions** — 12.1–12.3 deduce the counts by discriminant, under the index condition and of torsion from any count of fields unramified outside m. They need 10.2 and 10.3, but not Layer 7.
