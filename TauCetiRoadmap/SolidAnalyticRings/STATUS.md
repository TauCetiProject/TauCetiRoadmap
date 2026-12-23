<!--tauceti-status:v1 {"roadmap":"SolidAnalyticRings","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"spectral §1.1–1.4; separator for ∏ℤ, free solid measures ℤ■[S], tensor uniqueness; product tensor, flatness and derived reflection of §1.5","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.1 coefficient datum; stages V_f, transitions and block maps of §5.2; the completed countable-sum formula of §5.3–5.4","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"5d0add6ec8087e0ac35ca22bbfdf963f6086dda4f4a82ddcdacda1b8e07737cc","roadmap":"SolidAnalyticRings","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: SolidAnalyticRings

This file documents the status of the SolidAnalyticRings roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the integer-coefficient light solid theory of §1.5 is done. The solid category is Grothendieck abelian, solidification and the closed monoidal reflection exist, ℝ solidifies to zero, and ∏ℤ is now the solidification of the null-sequence module and a projective, finitely presentable solid module. Still open in Layer 1 are the separator half of the generator theorem, the free solid measures, the derived reflection and all the spectral work of §1.1–1.4. Layer 5 has started with the combinatorics of proper profiles. Layers 2, 3, 4, 6 and 7 are untouched.

### Named results

- **Light solidification** — light solid modules form a Grothendieck abelian full subcategory, closed under limits, colimits and extensions, whose inclusion has a left adjoint ([`isGrothendieckAbelian_lightSolid`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Reflection.html#TauCeti.isGrothendieckAbelian_lightSolid), [`isLightSolid_isRightAdjoint`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Reflection.html#TauCeti.isLightSolid_isRightAdjoint)).
- **The closed symmetric monoidal reflection** — solid modules carry a closed symmetric monoidal structure, with the solidified tensor and the discrete coefficient ring as unit, and solidification is strong braided monoidal for it. Existence is proved; uniqueness is not ([`isLightSolid_closed_monoidal_reflection`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Monoidal.html#TauCeti.isLightSolid_closed_monoidal_reflection)).
- **∏ℤ is the solidified null sequence** — for a quotient R of ℤ, the solidification of the null-sequence module is ∏_ℕ R, with the unit sent to the null sequence of unit vectors. This is the README's check P■ ≅ ∏_ℕℤ ([`lightSolidificationNullSeqIso`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Projective.html#TauCeti.lightSolidificationNullSeqIso)).
- **∏ℤ is compact projective** — ∏_ℕ R is [projective](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Projective.html#TauCeti.projective_lightSolidPi) and [finitely presentable](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Projective.html#TauCeti.isFinitelyPresentable_lightSolidPi) among light solid modules. This is two of the three properties the generator theorem asks of it.
- **The solidification of ℝ vanishes** — the harmonic-series obstruction kills the light solidification of ℝ, and of every real topological vector space ([`isZero_leftAdjoint_obj_lightCondModOfTop_real`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Real.html#TauCeti.isZero_leftAdjoint_obj_lightCondModOfTop_real)).

### Notable definitions and infrastructure

- **Solidity and the null-sequence module** — [`IsLightSolid`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Basic.html#TauCeti.IsLightSolid) asks that 1−σ* be invertible on internal Hom out of the [null-sequence module](https://taucetiproject.org/docs/TauCeti/Condensed/Light/NullSequence/Basic.html#TauCeti.nullSeq). That module is internally projective, [projective](https://taucetiproject.org/docs/TauCeti/Condensed/Light/NullSequence/Projective.html#TauCeti.projective_nullSeq) and finitely presentable. Its projectivity is what makes ∏ℤ projective.
- **Summation in solid modules** — [tail sums](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Summation.html#TauCeti.IsLightSolid.tailSum) and [sums](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Summation.html#TauCeti.IsLightSolid.sum) of profinite families of null sequences, which are linear, natural and allow interchange of summation. They are how maps out of ∏ℤ are built.
- **Proper profiles** — [`ProperProfile`](https://taucetiproject.org/docs/TauCeti/Order/Northcott/Profile.html#TauCeti.ProperProfile), the natural-valued functions with finite sublevel sets. Every proper profile on a product [dominates a sum f(i)+g(k)](https://taucetiproject.org/docs/TauCeti/Order/Northcott/Profile.html#TauCeti.ProperProfile.exists_prodAdd_le), and the sum functor is final. This indexes the completed-sum colimit of Layer 5.

### Roadmap coverage

**Layer 1 is partial.** The §1.3 internal projectivity is done in every universe, but its cross-universe comparisons of the marked diagram are not. Done in §1.5: the solidity test in its equivalent forms, the abelian structure and reflection, the closed monoidal reflection, solidity of discrete modules and their products, closure under internal Hom and extensions, the vanishing of ℝ's solidification, and the identification of ∏ℤ as the projective, finitely presentable solidification of the null sequence. Open in §1.5 (the tree index has none of these):

- the separator property of ∏ℤ and the assembled `isLightSolid_reflective_and_generator`;
- uniqueness of the tensor;
- the free solid measures ℤ■[S] for general light profinite S;
- the product-tensor and flatness theorems;
- the derived reflection.

The spectral sections §1.1, §1.2 and §1.4 are untouched.

**Layer 5 is partial.** The profile-only part of §5.2 is proved: the two-index comparison, its finality, and the failure of ω₁-filteredness. Nothing that depends on the coefficient datum has landed. That leaves §5.1, the stages V_f and block maps of §5.2, and §5.3–5.4 open.

**Layers 2, 3, 4, 6 and 7 are untouched.**

## The frontier

- **The compact projective generator** — projectivity and finite presentability of ∏ℤ are done. What remains of `isLightSolid_reflective_and_generator` is the separator property.
- **Free solid measures** — the identification ℤ■[S] ≃ lim ℤ[S_n] ≅ ∏_Jℤ for a light profinite S with a sequential finite-quotient presentation, with compact projectivity and generation for infinite S.
- **The derived solid reflection** — prove `derivedLightSolid_isRightAdjoint`, that complexes whose cohomology sheaves are all solid form a reflective subcategory.
- **Product tensor and flatness** — prove (∏_Iℤ)⊗ᴸ■(∏_Jℤ) ≅ ∏_(I×J)ℤ for countable I and J, and flatness of ∏_ℕℤ. Both need the derived solid tensor.
- **Condensed spectra (§1.1–1.4)** — the hypercomplete spectral site, δ, and spectral solidity. They rest on the EnhancedDerivedSheaves and GeneralizedCohomology suppliers and gate Layers 2–7.
