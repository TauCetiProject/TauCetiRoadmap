<!--tauceti-status:v1 {"roadmap":"CrystallineCohomologyPartII","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Witt schemes and the Rlim formula, RΓ(X, WO_X)[1/F], Rf_* on the isogeny quotient, the tensor convention, global §0.9, and §0.5–§0.8","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"e0c1c4bf01923de5a2b79749e3df91f6bd6d77594ed5cbde7cda4e8dd055dc1d","roadmap":"CrystallineCohomologyPartII","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: CrystallineCohomologyPartII

This file documents the status of the CrystallineCohomologyPartII roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partial. The Witt vector sheaves, their ideal sheaves and exact sequences, and the Frobenius-inverted sheaf are in place. Invariance under nilpotents holds at the sheaf level, right derived functors descend to Serre quotients degreewise, and the Frobenius factorization of §0.9 holds for affine schemes. No cohomology of the Witt sheaves has been formalised. Layers 1 to 6, from h-descent to the point-count congruences, have not begun.

### Named results

- **Witt vectors forget nilpotents after Frobenius inversion** — on a locally noetherian scheme with p = 0, [W(O_X)[1/F] → ι_*W(O_{X_red})[1/F] is an isomorphism](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/Ideal/FrobeniusInverted.html#AlgebraicGeometry.Scheme.isIso_frobeniusInvertedWittVectorSheafMap_nilradical_subschemeι). This is §0.4 (iii). Under the isogeny convention, restricting WO_X to V(J) is an isomorphism modulo bounded torsion [precisely when J is nil of bounded exponent](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/BoundedTorsion.html#AlgebraicGeometry.Scheme.IdealSheafData.isoModSerre_wittVectorSheafRestrict_iff).
- **The bijectivity criterion for W(f)[1/F]** — for a ring map f : A → B in characteristic p, [W(f)[1/F] is an isomorphism](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Frobenius/Inverted.html#TauCeti.WittVector.FrobeniusInverted.map_bijective_iff) exactly when ker f is nil of bounded exponent and a fixed power p^N of every element of B lies in the image.
- **Frobenius factorization through affine universal homeomorphisms** — for a finitely presented p-radical map f : A → B in characteristic p, there are N and g : Spec A → Spec B with both composites equal to [the N-fold absolute Frobenius](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Frobenius/Factorization.html#AlgebraicGeometry.Scheme.exists_SpecMap_comp_eq_iterateFrobenius). This is the affine case of §0.9.
- **The Witt ideal and Verschiebung sequences** — for an ideal sheaf I, [0 → WI → WO_X → ι_*WO_{V(I)} → 0](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/Ideal/Basic.html#AlgebraicGeometry.Scheme.IdealSheafData.shortExact_wittIdealSheaf) and [0 → W_nI → W_{n+k}I → W_kI → 0](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/Ideal/Verschiebung.html#AlgebraicGeometry.Scheme.IdealSheafData.shortExact_truncatedWittIdealSheafIterateVerschiebung) are short exact.
- **Right derived functors modulo Serre classes** — if every RⁿF carries a Serre class P into Q, then [each RⁿF sends isomorphisms modulo P to isomorphisms modulo Q](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/SerreClass.html#CategoryTheory.Functor.isoModSerre_rightDerived_map). For bounded torsion [no hypothesis is needed](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DerivedCategory/RightDerivedFunctor/SerreClass.html#CategoryTheory.Functor.isoModSerre_isBoundedTorsion_rightDerived_map).

### Notable definitions and infrastructure

- [The sheaf of Witt vectors WO_X](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/Basic.html#AlgebraicGeometry.Scheme.wittVectorSheaf) and its truncations [W_nO_X](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/Basic.html#AlgebraicGeometry.Scheme.truncatedWittVectorSheaf) are sheaves of rings on any scheme, with WO_X [the limit of the W_nO_X](https://taucetiproject.org/docs/TauCeti/Algebra/Category/Ring/WittVector.html#CategoryTheory.Sheaf.isLimitWittVectorCone).
- [The Frobenius-inverted sheaf W(O_X)[1/F]](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/WittVector/FrobeniusInverted.html#AlgebraicGeometry.Scheme.frobeniusInvertedWittVectorSheaf) is a sequential colimit whose sections over an affine open Spec A are W(A)[1/F].
- [Bounded torsion](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/SerreClass/BoundedTorsion.html#CategoryTheory.ObjectProperty.isBoundedTorsion) is a Serre class. In the localization of sheaves at it, a sheaf [becomes zero](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/SerreClass/SheafLocalization.html#CategoryTheory.Sheaf.isZero_obj_iff_exists_nonzero_nsmul_eq_zero) exactly when a single nonzero integer kills it. This is the isogeny convention of §0.2.

### Roadmap coverage

Layer 0 is partial, and Layers 1–6 are untouched.

- **§0.1.** The sheaves, the Witt ideal sheaves and both exact sequences are done. Witt schemes W_nX, quasi-coherence of W_nI on them, the comparison of direct images and the Rlim formula are missing.
- **§0.2.** The Serre class, its zero criterion and the degreewise descent of right derived functors exist. The derived functor on D⁺ of the quotient, its application to f_\* on sheaves, and the tensor convention are missing.
- **§0.3.** The sheaf and its functoriality are done. RΓ(X, WO_X)[1/F] is not.
- **§0.4.** Part (iii) is done for locally noetherian X. The isogeny form of (i) holds for nilpotent ideals, and (ii) holds for powers and for I ≤ J with Jⁿ ≤ I. The tensor forms and the consequences for cohomology are missing.
- **§0.9.** The affine case is done, using the Fitting-ideal bound [Ann(M)^rank F ≤ Fitt₀(M)](https://taucetiproject.org/docs/TauCeti/RingTheory/FittingIdeal/Determinant.html#TauCeti.annihilator_pow_finrank_le_fittingIdeal_zero) and the fact that [universal homeomorphisms in characteristic p are p-radical](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/UniversalHomeomorphism.html#TauCeti.AlgebraicGeometry.IsUniversalHomeomorphism.isPRadical). Gluing over a quasi-compact base is missing.
- **§0.5–§0.8.** Only the affine p-power argument of §0.5 exists. Mayer–Vietoris, higher direct images, finiteness and slopes are not in the tree.

## The frontier

- **Global Frobenius factorization (§0.9)**: cover a quasi-compact Y by finitely many affines, take one exponent for all, and glue the local maps φ : f_\*O_X → O_Y into g with f∘g = F_Y^N and g∘f = F_X^N.
- **Derived functors on the isogeny quotient (§0.2)**: apply the abstract degreewise descent to Γ and f_\* on sheaves of abelian groups, obtain Rf_\* on D⁺(Sh(X)_ℚ) commuting with q, and set up WI_K = WI ⊗ ℚ.
- **Frobenius-inverted Witt cohomology (§0.3, §0.5 (i))**: define RΓ(X, WO_X)[1/F] and identify it with RΓ(X, W(O_X)[1/F]) for qcqs X. This needs cohomology to commute with filtered colimits. With the global §0.9, invariance under finite universal homeomorphisms follows.
- **Witt schemes and the Rlim formula (§0.1)**: realise W_nO_X as the structure sheaf of W_nX, prove W_nI quasi-coherent there, and prove RΓ(X, WI) ≅ Rlim RΓ(X, W_nI). This needs CrystallineCohomology §CR.4.6 and EnhancedDerivedSheaves §E1.3.
- **Higher direct images and finiteness (§0.6–§0.8)**: these close Layer 0; §0.7 and §0.8 need the Rlim formula.
