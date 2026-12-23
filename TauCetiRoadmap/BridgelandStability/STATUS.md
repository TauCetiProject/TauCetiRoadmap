<!--tauceti-status:v1 {"roadmap":"BridgelandStability","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the characterisation of bounded hearts in Lemma 3.2 (hom-vanishing and filtrations by shifted heart objects)","state":"partial"},{"id":"Layer 2","remaining":"abelian structure on slices (§2.1); Bridgeland's Lemma 5.2 (§2.2); Proposition 5.3 (§2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the topology on Stab_Λ(C) with local injectivity and continuity of phases (§4.2), Bridgeland's metric (§4.3)","state":"partial"},{"id":"Layer 5","remaining":"the actions of GL2PlusCover, of ℂ and of autoequivalences on (pre-)stability conditions (§5.2)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"07e5c06cb029f26ba400572a72268081bf1973b9b39af549a48d1fee76d9a62d","roadmap":"BridgelandStability","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: BridgelandStability

This file documents the status of the BridgelandStability roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done: Harder–Narasimhan theory for slicings, interval subcategories and the generalised metric. In Layer 1, the t-structures of a slicing and `K₀` of a bounded heart are proved, but the characterisation of bounded hearts is not. Pre-stability conditions exist without Lemma 5.2 or Proposition 5.3, and the universal cover of `GL⁺(2, ℝ)` is built but does not yet act on anything. The support property, stability conditions, their topology and the deformation theorem have not begun.

### Named results

- **The t-structures of a slicing** — for every real `a`, the interval subcategories `P((a, ∞))` and `P((−∞, a + 1])` form a bounded t-structure with heart `P((a, a + 1])`, whose truncations are the interval truncations (Bridgeland, after Lemma 3.4; [`Slicing.heart_tStructure`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Slicing/TStructure.html#TauCeti.Slicing.heart_tStructure)).
- **`K₀` of a bounded heart** — the inclusion of the heart induces an isomorphism of abelian `K₀` of the heart with triangulated `K₀`, inverse to the alternating sum of cohomology classes. For the standard heart this is the known comparison for the bounded derived category ([`TStructure.heartK0Equiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Heart.html#CategoryTheory.Triangulated.TStructure.heartK0Equiv)).
- **Bridgeland's Lemma 6.1, with Bayer's Lemma 2.8** — the distance between slicings is the supremum of the differences of their extreme phases, and that supremum may be taken over the semistable objects of one slicing ([`Slicing.edist_eq_iSup`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Slicing/Metric.html#TauCeti.Slicing.edist_eq_iSup), [`Slicing.edist_eq_iSup_P`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Slicing/Metric.html#TauCeti.Slicing.edist_eq_iSup_P)).
- **Uniqueness of Harder–Narasimhan filtrations for a slicing** — two HN filtrations of isomorphic objects have the same phases and isomorphic factors, with compatible steps ([`Slicing.exists_iso_obj`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Slicing/Uniqueness.html#TauCeti.Slicing.exists_iso_obj)).
- **Bridgeland's Proposition 2.4** — a stability function with no infinite chains of subobjects of increasing phase, and none of quotients of decreasing phase, has the HN property ([`hasHNProperty_of_wellFounded`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/StabilityFunction/HNProperty.html#CategoryTheory.StabilityFunction.hasHNProperty_of_wellFounded)).

### Notable definitions and infrastructure

- **Pre-stability conditions and their mass** — a slicing with a central charge `Z : Λ →+ ℂ` through a class map, satisfying the ray condition ([`PreStabilityCondition`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/StabilityCondition/PreStability.html#TauCeti.PreStabilityCondition)). The [mass](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/StabilityCondition/PreStability.html#TauCeti.PreStabilityCondition.mass) bounds `|Z|` and vanishes only on zero objects. Lemma 5.2, Proposition 5.3 and the group actions are to be stated on it.
- **The extended metric space of slicings** ([`Slicing.instEMetricSpace`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Slicing/Metric.html#TauCeti.Slicing.instEMetricSpace)), the slicing half of the topology on `Stab_Λ(C)` in §4.2.
- **The universal cover of `GL⁺(2, ℝ)`** in Bridgeland's pair model ([`GL2PlusCover`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/GL2PlusCover.html#TauCeti.GL2PlusCover)). It is a contractible topological group, a covering of `GL⁺(2, ℝ)` with kernel generated by `(1, φ ↦ φ + 2)`, identified with the universal covering group, and `ℂ` embeds in it.

### Roadmap coverage

**Layer 0** is done, including §0.4 and its shift formula. **Layer 1** is partial. Bounded t-structures are determined by their hearts and give slicings, `K₀` of a bounded heart is in place, and §1.2 is complete with its non-injectivity check. The hom-vanishing and filtration characterisation of bounded hearts in Lemma 3.2 is not in the tree. **Layer 2** is partial. §2.1 is done except the abelian structure on each slice, which has only its closure properties. §2.2 has the definition, the mass and its bounds, and generation by semistable classes, but not Lemma 5.2. §2.3 is untouched. **Layer 4** is partial. §4.1 is in place, though it is unclear whether evaluation on a basis is recorded as `ℂ`-linear. §§4.2–4.3 are untouched. **Layer 5** is partial: §5.1 is done with its checks, and §5.2 is untouched. **Layers 3 and 6–8** are untouched. A search finds no support property, no stability-condition type, no Jordan–Hölder theory for subobject lattices and no torsion-theory comparison.

## The frontier

- **Bridgeland's Lemma 5.2 (§2.2)** — each slice of a pre-stability condition is closed under kernels and cokernels in the heart `P((φ − 1, φ])`, so it is abelian. Its inputs are now all present: the heart from §1.2, Lemma 3.4 and the ray condition. The abelian structure on slices of a stability function (§2.1) is the analogous open item.
- **Bridgeland's Proposition 5.3 (§2.3)** — pre-stability conditions are equivalent to bounded hearts with a stability function that has the HN property. `K₀` of the heart and the t-structure at `0` are ready. The backward direction still needs HN filtrations built from the cohomology filtration, and the forward direction needs Lemma 5.2.
- **The support property and `Stab_Λ(C)` (§3.1)** — define it, prove the norm form and the finiteness statements. Everything in Layers 3, 4.2–4.3 and 6 waits on this.
- **The action on pre-stability conditions (§5.2)** — the left action of `GL2PlusCover` and of `ℂ` needs only §§2.2 and 5.1, both now available. Preserving the support property needs §3.1, and continuity needs §4.2.
- **The rest of Bridgeland's Lemma 3.2 (§1.1)** — characterise hearts of bounded t-structures by hom-vanishing between shifts and finite filtrations.
