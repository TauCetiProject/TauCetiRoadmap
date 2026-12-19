<!--tauceti-status:v1 {"roadmap":"CrystallineCohomologyPartII","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9","ts":"2026-12-16T17:34:19+11:00"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Witt schemes and the Rlim formula, RΓ(X, WO_X)[1/F], Rf_* on the isogeny quotient and the tensor convention, §0.5–§0.9","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"72c72c1791df01bb07417a2da0b39d210f31e5e75ee99820b3ad10ada23e8578","roadmap":"CrystallineCohomologyPartII","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9"}-->
# Status: CrystallineCohomologyPartII

This file documents the status of the CrystallineCohomologyPartII roadmap up until `26520af` (2026-12-16T17:34:19+11:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partial. The Witt vector sheaves, their ideal sheaves with the Witt ideal and Verschiebung sequences, and the Frobenius-inverted sheaf are in place. Invariance under nilpotents holds at the sheaf level, and right derived functors are now known to descend to Serre quotients one degree at a time. No cohomology of the Witt sheaves has been formalised. Layers 1 to 6, from h-descent to the point-count congruences, have not begun.

### Named results

- **Frobenius inversion forgets the nilradical**: on a locally noetherian scheme with p = 0, [W(O_X)[1/F] → ι_*W(O_{X_red})[1/F] is an isomorphism](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/Ideal/FrobeniusInverted.html#AlgebraicGeometry.Scheme.isIso_frobeniusInvertedWittVectorSheafMap_nilradical_subschemeι). This is §0.4 (iii). For a general ideal sheaf J the map is an isomorphism [exactly when J is nil of bounded exponent on each affine open](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/Ideal/FrobeniusInverted.html#AlgebraicGeometry.Scheme.IdealSheafData.isIso_frobeniusInvertedWittVectorSheafMap_subschemeι_iff).
- **Rational Witt vectors forget nilpotent ideal sheaves**: restricting WO_X to V(J) is an isomorphism modulo bounded-torsion sheaves [precisely when J is nil of bounded exponent](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/BoundedTorsion.html#AlgebraicGeometry.Scheme.IdealSheafData.isoModSerre_wittVectorSheafRestrict_iff). The inclusion [W(Iⁿ) → WI](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/BoundedTorsion.html#AlgebraicGeometry.Scheme.IdealSheafData.isoModSerre_wittIdealSheafInclusion_pow) is likewise an isomorphism up to bounded torsion.
- **The bijectivity criterion for W(f)[1/F]**: for a ring map f : A → B in characteristic p, [W(f)[1/F] is an isomorphism](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Frobenius/Inverted.html#TauCeti.WittVector.FrobeniusInverted.map_bijective_iff) exactly when ker f is nil of bounded exponent and some fixed power p^N of every element of B lies in the image. It has a [bounded-torsion analogue for W(f)](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/BoundedTorsion.html#WittVector.isoModSerre_isBoundedTorsion_map_iff).
- **The Witt ideal and Verschiebung sequences**: for an ideal sheaf I, [0 → WI → WO_X → ι_*WO_{V(I)} → 0](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/Ideal/Basic.html#AlgebraicGeometry.Scheme.IdealSheafData.shortExact_wittIdealSheaf) and [0 → W_nI → W_{n+k}I → W_kI → 0](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/Ideal/Verschiebung.html#AlgebraicGeometry.Scheme.IdealSheafData.shortExact_truncatedWittIdealSheafIterateVerschiebung) are short exact. For k = 1 the second is the V-sequence of §0.1.
- **Right derived functors modulo Serre classes**: if every RⁿF carries a Serre class P into Q, then [each RⁿF sends isomorphisms modulo P to isomorphisms modulo Q](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/SerreClass.html#CategoryTheory.Functor.isoModSerre_rightDerived_map). For bounded torsion [no hypothesis is needed](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/SerreClass.html#CategoryTheory.Functor.isoModSerre_isBoundedTorsion_rightDerived_map).

### Notable definitions and infrastructure

- [The sheaf of Witt vectors WO_X](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/Basic.html#AlgebraicGeometry.Scheme.wittVectorSheaf) and its truncations [W_nO_X](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/Basic.html#AlgebraicGeometry.Scheme.truncatedWittVectorSheaf) are sheaves of rings on any scheme, with WO_X [the limit of the W_nO_X](https://taucetiproject.org/docs/TauCeti/Algebra/Category/Ring/WittVector.html#CategoryTheory.Sheaf.isLimitWittVectorCone).
- [The Frobenius-inverted sheaf W(O_X)[1/F]](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/FrobeniusInverted.html#AlgebraicGeometry.Scheme.frobeniusInvertedWittVectorSheaf) is a sequential colimit whose sections over an affine open Spec A are W(A)[1/F]. It is [functorial in the scheme](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/FrobeniusInverted.html#AlgebraicGeometry.Scheme.Hom.frobeniusInvertedWittVectorSheafMap).
- [Bounded torsion](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/SerreClass/BoundedTorsion.html#CategoryTheory.ObjectProperty.isBoundedTorsion) is a Serre class. In the localization of sheaves at it, a sheaf [becomes zero](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/SerreClass/SheafLocalization.html#CategoryTheory.Sheaf.isZero_obj_iff_exists_nonzero_nsmul_eq_zero) exactly when a single nonzero integer kills it. This is the isogeny convention of §0.2.

### Roadmap coverage

Layer 0 is partial, and Layers 1–6 are untouched.

- **§0.1.** The sheaves, the Witt ideal sheaves and both exact sequences are done. Truncation of Witt ideal sheaves is [surjective on sections over every open](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/Ideal/Basic.html#AlgebraicGeometry.Scheme.IdealSheafData.wittIdealSheafTruncate_hom_app_surjective). Still missing are Witt schemes W_nX, quasi-coherence of W_nI on them, the comparison of direct images and the Rlim formula.
- **§0.2.** The Serre class, its zero criterion and the degreewise descent of right derived functors exist. Missing are the derived functor on D⁺ of the quotient, its application to f_\* on sheaves, and the tensor convention.
- **§0.3.** The sheaf and its functoriality are done; RΓ(X, WO_X)[1/F] is not.
- **§0.4.** Part (iii) is done for locally noetherian X. The isogeny form of (i) holds for nilpotent ideals, and (ii) holds for powers and for I ≤ J with Jⁿ ≤ I. The tensor forms and the consequences for cohomology are missing.
- **§0.5–§0.9.** Of these, only the affine p-power argument of §0.5 exists. The Frobenius factorization of §0.9 is not in the tree.

## The frontier

- **Derived functors on the isogeny quotient (§0.2)**: the degreewise descent is proved abstractly. What remains is to apply it to Γ and f_\* on sheaves of abelian groups, to obtain Rf_\* on D⁺(Sh(X)_ℚ) commuting with q, and to set up WI_K = WI ⊗ ℚ.
- **Witt schemes and the Rlim formula (§0.1)**: what remains is to realise W_nO_X as the structure sheaf of W_nX, prove W_nI quasi-coherent there, and prove RΓ(X, WI) ≅ Rlim RΓ(X, W_nI). This needs CrystallineCohomology §CR.4.6 and EnhancedDerivedSheaves §E1.3.
- **Frobenius-inverted Witt cohomology (§0.3)**: define RΓ(X, WO_X)[1/F] and identify it with RΓ(X, W(O_X)[1/F]) for qcqs X. This needs cohomology to commute with filtered colimits.
- **Finite universal homeomorphisms (§0.9, §0.5)**: prove the Frobenius factorization g with f∘g = F_Y^N and g∘f = F_X^N for finite, finitely presented universal homeomorphisms. Then globalise the affine p-power argument of §0.5, whose part (ii) also uses Stein factorization from SchemeAndStackFoundations §4.9.
- **Higher direct images and finiteness (§0.7, §0.8)**: these come last in Layer 0, and they depend on the Rlim formula of §0.1.
