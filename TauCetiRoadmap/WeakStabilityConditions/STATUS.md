<!--tauceti-status:v1 {"roadmap":"WeakStabilityConditions","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2 weak HN filtrations (uniqueness, μ±, Noetherian existence) and §0.3 torsion pairs at a slope","state":"partial"},{"id":"Layer 1","remaining":"§1.2 the correspondence between weak pre-stability conditions and hearts with a weak stability function having the HN property","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"38a0cc3012a54e9bddecc5a7dde00e316546dd8d138926494c68f0f24bc2d119","roadmap":"WeakStabilityConditions","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: WeakStabilityConditions

This file documents the status of the WeakStabilityConditions roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The definitions are in place. Section 0.1 (weak stability functions, slopes, the zero-charge subcategory) and section 1.1 (weak pre-stability conditions) are proved in full, together with their checks. Harder–Narasimhan theory, the torsion pairs at a slope and the description by hearts are still open. Layers 2 and 3, Noetherian torsion, the support property and the tilting theorem, have not begun.

### Named results

- **The weak see-saw** — along a short exact sequence `0 → A → E → B → 0`, `μ(A) ≤ μ(E)` exactly when `μ(A) ≤ μ(B)`, with the strict and converse forms under the roadmap's nonvanishing hypotheses ([`slope_X₁_le_slope_X₂_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/WeakStabilityFunction/Basic.html#CategoryTheory.WeakStabilityFunction.slope_X₁_le_slope_X₂_iff), [`slope_X₁_lt_slope_X₃_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/WeakStabilityFunction/Basic.html#CategoryTheory.WeakStabilityFunction.slope_X₁_lt_slope_X₃_iff)).
- **The zero-charge subcategory is a Serre class** — objects of charge zero are closed under subobjects, quotients and extensions ([`instIsSerreClassZeroCharge`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/WeakStabilityFunction/Basic.html#CategoryTheory.WeakStabilityFunction.instIsSerreClassZeroCharge)), and every nonzero object of real charge is semistable of slope `+∞` ([`isSemistable_of_im_eq_zero`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/WeakStabilityFunction/Basic.html#CategoryTheory.WeakStabilityFunction.isSemistable_of_im_eq_zero)).
- **Hom-vanishing for weak semistability** — there is no nonzero map from a semistable object to a semistable object of strictly smaller slope ([`IsSemistable.hom_eq_zero_of_slope_lt`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/WeakStabilityFunction/Basic.html#CategoryTheory.WeakStabilityFunction.IsSemistable.hom_eq_zero_of_slope_lt)).
- **Stability functions are weak stability functions** — with `A⁰ = 0`, phase equal to the phase of the slope, and the same semistable objects ([`phase_eq_phaseOfSlope`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/WeakStabilityFunction/StabilityFunction.html#CategoryTheory.StabilityFunction.phase_eq_phaseOfSlope), [`isSemistable_toWeakStabilityFunction_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/WeakStabilityFunction/StabilityFunction.html#CategoryTheory.StabilityFunction.isSemistable_toWeakStabilityFunction_iff)).
- **Pre-stability conditions are the weak ones with no zero-charge objects** — an equivalence between the two notions ([`equivWeakPreStabilityCondition`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/StabilityCondition/WeakPreStability.html#TauCeti.PreStabilityCondition.equivWeakPreStabilityCondition)), alongside `P(n) ∩ {Z = 0} = A⁰[n − 1]` ([`P_intCast_and_Z_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/StabilityCondition/WeakPreStability.html#TauCeti.WeakPreStabilityCondition.P_intCast_and_Z_eq_zero_iff)).

### Notable definitions and infrastructure

- **Weak stability functions** ([`WeakStabilityFunction`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/WeakStabilityFunction/Basic.html#CategoryTheory.WeakStabilityFunction)), with slopes in `WithTop ℝ` and the slope-to-phase map [`phaseOfSlope`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/WeakStabilityFunction/Phase.html#WithTop.phaseOfSlope). Together they fix conventions W1–W4, which all later HN and tilting arguments use.
- **Weak pre-stability conditions** ([`WeakPreStabilityCondition`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/StabilityCondition/WeakPreStability.html#TauCeti.WeakPreStabilityCondition)) are built on BridgelandStability's slicings. Their zero-charge part `A⁰(σ)` is the object that Layers 2 and 3 study.
- **The universal property of abelian K₀** ([`AbelianK0.lift`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Abelian.html#TauCeti.AbelianK0.lift)) turns additive invariants such as rank into central charges. This is how the `Z = i·rank` example on `k[x]`-modules is built.

### Roadmap coverage

Layer 0 is partial. Section 0.1 is done, including every check: `Z = 0`, `Z = i·rank` with `A⁰` the torsion modules, `Z = dim` failing, the slopes `0, 0, +∞` along `0 → x·k[x] → k[x] → k → 0`, and `k[x] ⊕ k` not semistable. Section 0.2 (weak HN filtrations, `μ±`, the Noetherian existence criterion) and section 0.3 (torsion pairs at a slope) have nothing in the tree. HN filtrations exist only for ordinary stability functions. Layer 1 is partial. Section 1.1 is done, including the check that the ℂ-action fails when `A⁰ ≠ 0`. Section 1.2, the bijection with hearts carrying a weak stability function with the HN property, is open. Layers 2 and 3 are untouched: the tree index holds no Noetherian torsion subcategories, weak support property, comparison of variants, topology, tilting property or tilt.

## The frontier

- **Weak Harder–Narasimhan filtrations (section 0.2)**: define them, prove that they are unique so that `μ⁺` and `μ⁻` are defined, and prove existence for a Noetherian `A` with `Im Z` discrete. The existence proof is the Macrì–Schmidt argument with the extra step of splitting off the largest subobject of real charge.
- **Torsion pairs at a slope (section 0.3)**: `(T^b, F^b)` as a torsion pair with `A⁰ ⊆ T^b`. This needs section 0.2.
- **Hearts and weak stability functions (section 1.2)**: the BLMNPS Lemma 14.4 correspondence, `exists_equiv_weakHeartPair` in `Suggested.lean`, which must be proved in full because the source gives no proof. This needs section 0.2.
- **Noetherian torsion subcategories (section 2.1)**: the chain criterion for Serre classes and BLMNPS Lemma 14.8. The Serre-class instance for `A⁰` is already in place to feed it.
- **The tilting theorem (section 3.2)**: BLMNPS Proposition 14.16 and Lemma 14.17. It is out of reach until sections 0.3, 1.2, 2.1, 2.2 and 3.1 are done.
