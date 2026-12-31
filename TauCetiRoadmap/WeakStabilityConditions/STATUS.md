<!--tauceti-status:v1 {"roadmap":"WeakStabilityConditions","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2 Noetherian existence of weak HN filtrations with discrete Im Z (and its k[x] checks); §0.3 torsion pairs (T^b, F^b) at a slope","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"§2.1 Noetherian torsion subcategories and Lemma 14.8; §2.2(d) Lemma 14.11; §2.3 comparison with the BLMS, PT and BMS variants","state":"partial"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"c611dfee749d82231b6ea428c2abb95b03a3ffef888a512eb34f9ca76c6eede2","roadmap":"WeakStabilityConditions","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: WeakStabilityConditions

This file documents the status of the WeakStabilityConditions roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Weak stability functions (§0.1), weak pre-stability conditions and their description by hearts (Layer 1), most of the support property and the topology are done. Harder–Narasimhan theory is done except for its existence theorem. Still open are the torsion pairs at a slope, Noetherian torsion subcategories, BLMNPS Lemma 14.11 and the comparison of variants. Layer 3, tilting, has not begun.

### Named results

- **Weak pre-stability conditions are hearts with a weak stability function** (BLMNPS Lemma 14.4) — weak pre-stability conditions correspond to bounded t-structures with a charge on `Λ` whose restriction to the heart is a weak stability function with the HN property. The semistable objects of the heart of slope `μ` are the nonzero objects of `P(φ(μ))` ([`equivWeakHeartPair`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/StabilityCondition/WeakPreStability/Heart.html#TauCeti.WeakPreStabilityCondition.equivWeakHeartPair), [`isSemistable_and_slope_eq_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/StabilityCondition/WeakPreStability/Heart.html#TauCeti.WeakPreStabilityCondition.isSemistable_and_slope_eq_iff)).
- **The weak see-saw** — along `0 → A → E → B → 0`, `μ(A) ≤ μ(E)` holds exactly when `μ(A) ≤ μ(B)`, with the strict and converse forms under the roadmap's nonvanishing hypotheses ([`slope_X₁_le_slope_X₂_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/WeakStabilityFunction/Basic.html#CategoryTheory.WeakStabilityFunction.slope_X₁_le_slope_X₂_iff)).
- **Uniqueness of Harder–Narasimhan filtrations** — for any class of semistable objects with hom-vanishing, HN filtrations are unique, so `μ⁺` and `μ⁻` are well defined ([`HNFiltration.instSubsingleton`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/HNFiltration.html#CategoryTheory.Abelian.HNFiltration.instSubsingleton)).
- **The support property in norm form** — a quadratic form negative definite on `ker Z` and nonnegative on the semistable classes exists exactly when `‖x‖ ≤ K‖Z(x)‖` on those classes ([`exists_supportProperty_iff_exists_norm_le`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/StabilityCondition/WeakPreStability/SupportProperty.html#TauCeti.WeakPreStabilityCondition.exists_supportProperty_iff_exists_norm_le)).
- **Stability conditions are the weak ones with no zero-charge objects** — both for pre-stability conditions and with the support property included ([`equivWeakStabilityCondition`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/StabilityCondition/WeakPreStability/SupportProperty.html#TauCeti.StabilityCondition.equivWeakStabilityCondition)).

### Notable definitions and infrastructure

- **Weak stability functions** ([`WeakStabilityFunction`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/WeakStabilityFunction/Basic.html#CategoryTheory.WeakStabilityFunction)) take slopes in `WithTop ℝ` and now also a [phase](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/WeakStabilityFunction/Phase.html#CategoryTheory.WeakStabilityFunction.phase) in `(0, 1]`. Their zero-charge subcategory is a Serre class, which is what the chain criterion of §2.1 will use.
- **The general HN filtration** ([`Abelian.HNFiltration`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/HNFiltration.html#CategoryTheory.Abelian.HNFiltration)) is defined for any class of semistable objects with a phase function. Ordinary and weak stability functions, and the heart of a weak pre-stability condition, are all instances of it. The factor-wise tests for `μ⁻ > b` and `μ⁺ ≤ b` are already set up for the torsion pairs of §0.3.
- **The topology on weak pre-stability conditions** ([`instTopologicalSpace`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/StabilityCondition/WeakPreStability/Topology.html#TauCeti.WeakPreStabilityCondition.instTopologicalSpace)) is the coarsest topology in which the charge and every `φ±(E)` are continuous. The planned GeometricStabilityConditions roadmap needs it for the continuity of tilt stability.

### Roadmap coverage

**Layer 0** is partial. §0.1 is done with its checks. §0.2 is done except for the Noetherian existence criterion with discrete `Im Z` and its `k[x]` checks. The tree holds the HN existence criteria for ordinary stability functions only. §0.3, the torsion pairs `(T^b, F^b)`, has nothing in the tree beyond the factor-wise slope bounds. **Layer 1** is done: §1.1 as before, and §1.2's correspondence with its description of the heart, its semistable objects and its zero-charge part. The specialisation to BridgelandStability's correspondence when `A⁰ = 0`, and the vector-space checks of §1.2, were not found in the tree. **Layer 2** is partial. §2.2 (a), (b), (c) and (e) and the §2.4 topology are done. §2.1 (Noetherian torsion subcategories, Lemma 14.8), §2.2(d) (Lemma 14.11) and §2.3 (the BLMS, PT and BMS variants) have nothing in the tree. **Layer 3** is untouched: no tilting property, no tilt and no tilt-as-action result.

## The frontier

- **Existence of weak HN filtrations (§0.2)**: prove that a Noetherian `A` with discrete `Im Z` has the HN property. Split off the largest subobject of real charge, then run the convex-hull argument of Macrì–Schmidt. The criterion in the tree for ordinary stability functions (Artinian and Noetherian) does not cover this case.
- **Torsion pairs at a slope (§0.3)**: show that `(T^b, F^b)` is a torsion pair with `A⁰ ⊆ T^b`, and describe both classes as extension closures. Uniqueness and the factor-wise tests for `μ±` are in place.
- **Noetherian torsion subcategories (§2.1)**: the chain criterion for Serre classes and BLMNPS Lemma 14.8 (`isNoetherianObject_of_isNoetherianTorsion` in `Suggested.lean`). Now that the heart correspondence exists, Lemma 14.8 can be stated on the heart of `σ`. §2.1 unblocks §2.2(d) and the tilting property.
- **The tilting property (§3.1)**: `WeakHeartPair.TiltingProperty` can now be stated on the landed [`WeakHeartPair`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/StabilityCondition/WeakPreStability/Heart.html#TauCeti.WeakHeartPair). The corrected Remark 14.14 needs §§0.2 and 2.1.
- **The tilting theorem (§3.2)**: BLMNPS Proposition 14.16 and Lemma 14.17, blocked on §§0.3, 2.1 and 3.1.
