<!--tauceti-status:v1 {"roadmap":"HeckeStacksAndLocalShtukasPartII","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2 defect and virtual dimension; §0.4 beyond GL_n in mixed characteristic (equal characteristic, general G, parahoric); §0.5; general κ_G in §0.6","state":"partial"},{"id":"Layer 1","remaining":"§1.2 fibrations and dimension recurrence (points done); §1.1 minimal-length theorem; §1.3 class polynomials; §1.4 dimension advantage","state":"partial"},{"id":"Layer 2","remaining":"locally closed strata and finite stratification (§2.3); chart dimensions (§2.4); geometric dimension formula (§2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 beyond the point-level GL_n case; §§4.2–4.7 generic Newton classes and cordiality","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"§7.1 twisted-product comparison; §§7.2–7.6 Levi obstruction, proper support and basic seed","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"8ea3708d706e14ffab726128b0f49b5a50bae1f4c78db273d50db10cf55ce842","roadmap":"HeckeStacksAndLocalShtukasPartII","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: HeckeStacksAndLocalShtukasPartII

This file documents the status of the HeckeStacksAndLocalShtukasPartII roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5, the double-flat bound and the parabolic factorization, is done. Layers 0, 1, 2, 4 and 7 are partial: their work so far is point-set, combinatorial or GL_n-only. Nothing geometric has a dimension yet. Layers 3, 6 and 8 have not begun.

### Named results

- **Nonemptiness for GL_n** ([`affineDeligneLusztigPoints_nonempty_iff_of_hasNewtonSlopes`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/GeneralLinearGroup.html#TauCeti.ADLV.affineDeligneLusztigPoints_nonempty_iff_of_hasNewtonSlopes)) — the affine Deligne–Lusztig set of b and a decreasing integral μ is nonempty exactly when the Newton vector of b is dominated by μ. One direction is [Mazur's inequality](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/MazurInequality.html#LinearMap.HasNewtonSlopes.dominates_of_toMatrix_eq) and the other a companion-matrix converse. It holds over the completed unramified extension of a local field and over Witt vectors.
- **Viehmann's bound on chart index sets** ([`chartIndices_bound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumericalSemigroup/DimensionBound.html#TauCeti.ExtendedSemiModule.chartIndices_bound)) — every extended semi-module for an increasing μ has 2|V| ≤ Σᵢ(2i+1−h)μᵢ − (h−1), with equality for the cyclic one of type μ. This is the combinatorial core of §2.5 and the headline stated in `Suggested.lean`.
- **Superbasic nonemptiness** ([`exists_mem_affineDeligneLusztigPoints_iff_sum_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Superbasic.html#TauCeti.ADLV.exists_mem_affineDeligneLusztigPoints_iff_sum_eq)) — for superbasic b of slope m/h, the locus of Hodge type μ has a point exactly when Σμᵢ = m. Each of its points [determines exactly one extended semi-module](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Superbasic.html#TauCeti.ADLV.existsUnique_extendedSemiModule_of_mem).
- **Deligne–Lusztig reduction on points** ([`image_panelProj`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/TitsSystem/Reduction.html#TauCeti.TitsSystem.image_panelProj)) — for any Tits system with ℓ(swσ(s)) = ℓ(w) − 2, the reduction map sends X_w(b) onto X_{swσ(s)}(b) ∪ X_{sw}(b), and length-preserving conjugations [are bijections](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/TitsSystem/Reduction.html#TauCeti.TitsSystem.bijOn_panelProj).
- **He's parabolic factorization** ([`parabolicFactorization`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/ParabolicFactorization.html#RootPairing.Base.parabolicFactorization)) — a shrunken w = x t^λ y splits as w₁w₂ [with lengths adding](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/ParabolicFactorization.html#RootPairing.Base.extendedAffineLength_conjExtendedAffineWeylGroup_neg_parabolicFactorLeft_mul_parabolicFactorRight). Its γ lies above λ_w^♭♭, and its terminal factor has σ-support containing that of η_σ(w).

### Notable definitions and infrastructure

- **Spherical loci in mixed characteristic**: [`wittSphericalLocus`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Spherical.html#TauCeti.ADLV.wittSphericalLocus) and [`wittBoundedSphericalLocus`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Spherical.html#TauCeti.ADLV.wittBoundedSphericalLocus) are X_μ(b) ⊂ X_≤μ(b) for GL_n, as functors on perfect algebras. The bounded locus is closed and the exact one open in it. These give the superbasic strata a geometric home.
- **The double-flat coweight**: [`doubleFlatOfWeyl`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/DoubleFlat.html#RootPairing.Base.doubleFlatOfWeyl) is λ_w^♭♭ in the full coweight lattice. It is characterised by [a universal property](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/DoubleFlat.html#RootPairing.Base.doubleFlatOfWeyl_rootLE_iff) and has the same σ-coinvariant class as λ. It is the lower bound that Layers 6 and 8 consume.
- **Extended semi-modules**: [`ExtendedSemiModule`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumericalSemigroup/ExtendedSemiModule.html#TauCeti.ExtendedSemiModule) labels Viehmann's strata. Together with leading indices and Frobenius divisibility of lattices, it carries the whole superbasic analysis.

### Roadmap coverage

- **Done:** Layer 5. Both §5.1 and §5.2 are proved in P∨, with descent to the original lattice left to §3.2, as the README intends.
- **Layer 0, partial:** §0.1 and §0.3 are done. §0.4 is done only for GL_n on perfect algebras. Equal characteristic, general reductive G and the parahoric variant are missing. For §0.2 the normal form and the [finite factor η_σ](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/IwahoriWeyl/FiniteFactor.html#RootPairing.Base.finiteFactor) exist, but the defect and the virtual dimension do not. §0.5 is untouched. §0.6 holds on points, with a [GL_n Kottwitz invariant](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/KottwitzInvariant.html#MonoidHom.TwistedConjClasses.kottwitzInvariant) but no general κ_G.
- **Layer 1, partial:** §1.2 holds on points only, without fibrations or the dimension formula. §§1.1, 1.3 and 1.4 are absent, and the index has no class polynomials.
- **Layer 2, partial:** §§2.1–2.2 are done. In §2.3 the lattice assignment on every determinant component and the shift between components are done; the locally closed strata are not. §2.4 has only points on cyclic strata. §2.5 has its combinatorial core and point-level nonemptiness, but no dimension.
- **Layer 4, partial:** only the point-level GL_n case of §4.1.
- **Layer 7, partial:** the P-alcove definition and its root inequalities from §7.1. The twisted-product comparison and §§7.2–7.6 are missing.
- **Untouched:** Layers 3, 6 and 8.

## The frontier

- **Superbasic strata as loci (§2.3)**: define S_(A,φ) inside the new GL_n spherical loci and prove the finite stratification of each determinant component. The point-level assignment and the shift are already in place.
- **Geometric ADLVs and dimension (§0.5)**: the index has no flag-variety locus and no dimension theory for these loci. This blocks §2.4, every dimension statement in Layers 1 to 3, and Layers 6 and 8.
- **Virtual dimension (§0.2)**: the normal form and η_σ exist. The defect def_G(b) is still missing; it waits on BunGAndNewtonStrata §1.15.
- **Twisted-product comparison (§7.1)**: the map from I×^(I_M)(I_M ẇ σ(I_M)) to IẇI for P-alcove elements needs the root-group filtrations and Lang's theorem from ReductiveGroupsPartII.
- **Class polynomials (§1.3)**: nothing in the index realises the σ-twisted cocenter of the affine Hecke algebra, which SmoothRepresentationsOfLocalGroups is to supply.
