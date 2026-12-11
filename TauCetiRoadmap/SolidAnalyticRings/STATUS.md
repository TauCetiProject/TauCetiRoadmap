<!--tauceti-status:v1 {"roadmap":"SolidAnalyticRings","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"spectral §1.1–1.4; ∏ℤ projectivity, separator and free solid measures; tensor uniqueness; product tensor, flatness and derived reflection of §1.5","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.1 coefficient datum; stages V_f, transitions and block maps of §5.2; the completed countable-sum formula of §5.3–5.4","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"b28830e186487178e407fe9a8e91f3a8a7d458686a362e7ab72035b6f63dde5d","roadmap":"SolidAnalyticRings","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: SolidAnalyticRings

This file documents the status of the SolidAnalyticRings roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the integer-coefficient light solid theory of §1.5 is done. The solid category is Grothendieck abelian, solidification and the closed monoidal reflection exist, ℝ solidifies to zero, and ∏ℤ has its universal property against the null sequence. Still open in Layer 1 are the generator theorem (projectivity, separator, free solid measures), the derived reflection, and all the spectral work of §1.1–1.4. Layer 5 has started with the combinatorics of proper profiles. Layers 2, 3, 4, 6 and 7 are untouched.

### Named results

- **Light solidification** — light solid modules form a Grothendieck abelian full subcategory, closed under limits, colimits and extensions, whose inclusion has a left adjoint ([`isGrothendieckAbelian_lightSolid`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Reflection.html#TauCeti.isGrothendieckAbelian_lightSolid), [`isLightSolid_isRightAdjoint`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Reflection.html#TauCeti.isLightSolid_isRightAdjoint)).
- **The closed symmetric monoidal reflection** — solid modules carry a closed symmetric monoidal structure, with the solidified tensor and the discrete coefficient ring as unit, and solidification is strong braided monoidal for it. Existence is proved; uniqueness is not ([`isLightSolid_closed_monoidal_reflection`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Monoidal.html#TauCeti.isLightSolid_closed_monoidal_reflection)).
- **The countable product of discrete integers represents null sequences** — for a quotient R of ℤ, ∏_ℕ R is solid, and maps from it into any solid module correspond bijectively to maps from the null-sequence module, by restriction along the unit vectors e_k. In effect this makes ∏ℤ the solidification of the null-sequence module ([`nullSeqToPi_comp_bijective`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Product.html#TauCeti.nullSeqToPi_comp_bijective), [`isLightSolid_pi_locallyConstant`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Product.html#TauCeti.isLightSolid_pi_locallyConstant)).
- **The solidification of ℝ vanishes** — the harmonic-series obstruction kills the light solidification of ℝ, and of every real topological vector space ([`isZero_leftAdjoint_obj_lightCondModOfTop_real`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Real.html#TauCeti.isZero_leftAdjoint_obj_lightCondModOfTop_real)).
- **Separable lower profiles** — every proper profile on a product of two countable index types dominates a sum f(i)+g(k) of proper profiles, and the sum functor is final, so profile colimits over a product can be computed over pairs ([`exists_prodAdd_le`](https://taucetiproject.org/docs/TauCeti/Order/Northcott/Profile.html#TauCeti.ProperProfile.exists_prodAdd_le), [`final_prodAddFunctor`](https://taucetiproject.org/docs/TauCeti/Order/Northcott/Profile.html#TauCeti.ProperProfile.final_prodAddFunctor)).

### Notable definitions and infrastructure

- **Solidity and the null-sequence module** — [`IsLightSolid`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Basic.html#TauCeti.IsLightSolid) asks that 1−σ* be invertible on internal Hom out of the [null-sequence module](https://taucetiproject.org/docs/TauCeti/Condensed/Light/NullSequence/Basic.html#TauCeti.nullSeq). That module is [internally projective](https://taucetiproject.org/docs/TauCeti/Condensed/Light/NullSequence/Projective.html#TauCeti.internallyProjective_nullSeq). Solidity is equivalent to [locality for the test maps](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Basic.html#TauCeti.isLightSolid_eq_isLocal) and to [unique solvability of the difference equation in sections](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Basic.html#TauCeti.isLightSolid_iff_existsUnique).
- **Summation in solid modules** — [tail sums](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Summation.html#TauCeti.IsLightSolid.tailSum) and [sums](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Summation.html#TauCeti.IsLightSolid.sum) of profinite families of null sequences, which are linear, natural and allow interchange of summation. It is how maps out of ∏ℤ are built.
- **Proper profiles** — [`ProperProfile`](https://taucetiproject.org/docs/TauCeti/Order/Northcott/Profile.html#TauCeti.ProperProfile), the natural-valued functions with finite sublevel sets. Their lattice of pointwise minima and maxima indexes the completed-sum colimit of Layer 5, and the category is [not ω₁-filtered](https://taucetiproject.org/docs/TauCeti/Order/Northcott/Profile.html#TauCeti.ProperProfile.not_isCardinalFiltered).

### Roadmap coverage

**Layer 1 is partial.** The §1.3 internal projectivity is done in every universe, but its cross-universe comparisons of the marked diagram are not. Done in §1.5: the solidity test in its equivalent forms, the abelian structure and reflection, the closed monoidal reflection, solidity of discrete modules and of products of discrete modules, closure under internal Hom and extensions, and the vanishing of ℝ's solidification. Open in §1.5: uniqueness of the tensor, projectivity and generation for ∏ℤ, the free solid measures, the product-tensor and flatness theorems, and the derived reflection. The spectral sections §1.1, §1.2 and §1.4 are untouched.

**Layer 5 is partial.** The profile-only part of §5.2 is proved: the two-index comparison, its finality, and the failure of ω₁-filteredness. Nothing that depends on the coefficient datum has landed, so §5.1, the stages V_f and block maps of §5.2, and §5.3–5.4 are all open.

**Layers 2, 3, 4, 6 and 7 are untouched.**

## The frontier

- **The compact projective generator** — prove `isLightSolid_reflective_and_generator`. ∏ℤ is now known to be solid and to represent maps out of the null sequence. What remains is its projectivity, finite presentability and separator property, together with the identification ℤ■[S] ≃ lim ℤ[S_n] ≅ ∏_Jℤ for a general light profinite S.
- **The derived solid reflection** — prove `derivedLightSolid_isRightAdjoint`, that complexes whose cohomology sheaves are all solid form a reflective subcategory.
- **Product tensor and flatness** — prove (∏_Iℤ)⊗ᴸ■(∏_Jℤ) ≅ ∏_(I×J)ℤ for countable I and J, and flatness of ∏_ℕℤ. Both need the generator and the derived solid tensor.
- **Condensed spectra (§1.1–1.4)** — the hypercomplete spectral site, δ, and spectral solidity. It rests on the EnhancedDerivedSheaves and GeneralizedCohomology suppliers and gates Layers 2–7.
- **The rest of §5.2** — the stages V_f, their ideal-map transitions, and block maps. These need the coefficient datum of §5.1, which in turn rests on §3.2–3.4.
