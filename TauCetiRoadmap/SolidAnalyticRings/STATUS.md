<!--tauceti-status:v1 {"roadmap":"SolidAnalyticRings","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"spectral §1.1–1.4; free solid measures ℤ■[S], tensor uniqueness; derived reflection and D(SolidAb) comparison; product tensor and flatness","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.1 coefficient datum; stages V_f, transitions and block maps of §5.2; the completed countable-sum formula of §5.3–5.4","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"5d0add6ec8087e0ac35ca22bbfdf963f6086dda4f4a82ddcdacda1b8e07737cc","roadmap":"SolidAnalyticRings","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: SolidAnalyticRings

This file documents the status of the SolidAnalyticRings roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the integer-coefficient light solid theory of §1.5 is done. The solid category is Grothendieck abelian with a closed monoidal reflection, ℝ solidifies to zero, and ∏ℤ is now a projective, finitely presentable separator. Derived solidity is defined and characterized on cohomology, but the derived reflection is not proved. Free solid measures, the tensor theorems and the spectral §1.1–1.4 are open; Layer 5 has only proper profiles, and Layers 2, 3, 4, 6 and 7 are untouched.

### Named results

- **Light solidification** — light solid modules form a Grothendieck abelian full subcategory, closed under limits, colimits and extensions, whose inclusion has a left adjoint ([`isGrothendieckAbelian_lightSolid`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Reflection.html#TauCeti.isGrothendieckAbelian_lightSolid), [`isLightSolid_isRightAdjoint`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Reflection.html#TauCeti.isLightSolid_isRightAdjoint)).
- **The compact projective generator ∏ℤ** — for a quotient R of ℤ, ∏_ℕ R is the [solidification of the null-sequence module](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Projective.html#TauCeti.lightSolidificationNullSeqIso), and it is [projective](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Projective.html#TauCeti.projective_lightSolidPi), [finitely presentable](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Projective.html#TauCeti.isFinitelyPresentable_lightSolidPi) and a [separator](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Separator.html#TauCeti.isSeparator_lightSolidPi) among light solid modules. All three properties the generator theorem asks for are proved, though they are not yet assembled into one statement.
- **The closed symmetric monoidal reflection** — solid modules carry a closed symmetric monoidal structure, with the solidified tensor and the discrete coefficient ring as unit, and solidification is strong braided monoidal for it. Existence is proved; uniqueness is not ([`isLightSolid_closed_monoidal_reflection`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Monoidal.html#TauCeti.isLightSolid_closed_monoidal_reflection)).
- **Derived solidity is detected on cohomology** — a complex of light condensed modules passes the derived null-sequence test exactly when every cohomology sheaf is light solid, so derived solid objects form a triangulated subcategory closed under retracts ([`isDerivedLightSolid_iff_isLightSolid_homology`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Derived.html#TauCeti.isDerivedLightSolid_iff_isLightSolid_homology)).
- **The solidification of ℝ vanishes** — the harmonic-series obstruction kills the light solidification of ℝ, and of every real topological vector space ([`isZero_leftAdjoint_obj_lightCondModOfTop_real`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Real.html#TauCeti.isZero_leftAdjoint_obj_lightCondModOfTop_real)).

### Notable definitions and infrastructure

- **Solidity and the null-sequence module** — [`IsLightSolid`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Basic.html#TauCeti.IsLightSolid) asks that 1−σ* be invertible on internal Hom out of the [null-sequence module](https://taucetiproject.org/docs/TauCeti/Condensed/Light/NullSequence/Basic.html#TauCeti.nullSeq), and [`IsDerivedLightSolid`](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Derived.html#TauCeti.IsDerivedLightSolid) asks the same of derived internal Hom. The module is projective and finitely presentable, and over any commutative ring its solidification is a separator. This is what makes ∏ℤ a compact projective generator.
- **Summation in solid modules** — [tail sums](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Summation.html#TauCeti.IsLightSolid.tailSum) and [sums](https://taucetiproject.org/docs/TauCeti/Condensed/Light/Solid/Summation.html#TauCeti.IsLightSolid.sum) of profinite families of null sequences, linear, natural and allowing interchange of summation; maps out of ∏ℤ are built from them.
- **Proper profiles** — [`ProperProfile`](https://taucetiproject.org/docs/TauCeti/Order/Northcott/Profile.html#TauCeti.ProperProfile), the natural-valued functions with finite sublevel sets. Every proper profile on a product [dominates a sum f(i)+g(k)](https://taucetiproject.org/docs/TauCeti/Order/Northcott/Profile.html#TauCeti.ProperProfile.exists_prodAdd_le), and the sum functor is final. This indexes the completed-sum colimit of Layer 5.

### Roadmap coverage

**Layer 1 is partial.** The §1.3 internal projectivity is done in every universe, but its cross-universe comparisons of the marked diagram are not. Done in §1.5: the solidity test in its equivalent forms, the abelian structure and reflection, the closed monoidal reflection, solidity of discrete modules and their products, closure under internal Hom and extensions, the vanishing of ℝ's solidification, the three generator properties of ∏ℤ, and the cohomological description of the derived solid subcategory. The tree index has none of the following, which remain open in §1.5: the assembled `isLightSolid_reflective_and_generator`, uniqueness of the tensor, the free solid measures ℤ■[S], the derived reflection and presentability, the comparison D(SolidAb_light)→D(Ab_light), and the product-tensor and flatness theorems. The spectral sections §1.1, §1.2 and §1.4 are untouched.

**Layer 5 is partial.** The profile-only part of §5.2 is proved: the two-index comparison, its finality, and the failure of ω₁-filteredness. Nothing that depends on the coefficient datum has landed, so §5.1, the stages V_f and block maps of §5.2, and §5.3–5.4 are open.

**Layers 2, 3, 4, 6 and 7 are untouched.**

## The frontier

- **The derived solid reflection** — the cohomological characterization is done. What remains is `derivedLightSolid_isRightAdjoint`, a left adjoint to the inclusion, along with presentability and closure of derived solid complexes under derived internal Hom.
- **Free solid measures** — the identification ℤ■[S] ≃ lim ℤ[S_n] ≅ ∏_Jℤ for a light profinite S with a sequential finite-quotient presentation, with compact projectivity and generation for infinite S.
- **Packaging the generator theorem** — every ingredient of `isLightSolid_reflective_and_generator` is proved for quotients of ℤ. What remains is the single statement in the README's universe and hom-size conventions.
- **Product tensor, flatness and uniqueness of the tensor** — (∏_Iℤ)⊗ᴸ■(∏_Jℤ) ≅ ∏_(I×J)ℤ for countable I and J, and flatness of ∏_ℕℤ. Both need the derived solid tensor, so they wait on the derived reflection.
- **Condensed spectra (§1.1–1.4)** — the hypercomplete spectral site, δ, and spectral solidity. They rest on the EnhancedDerivedSheaves and GeneralizedCohomology suppliers and gate Layers 2–7.
