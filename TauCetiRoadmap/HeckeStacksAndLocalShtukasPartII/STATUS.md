<!--tauceti-status:v1 {"roadmap":"HeckeStacksAndLocalShtukasPartII","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.5 equal characteristic and beyond GL_n; defect vs split ranks of J_b (§0.2); general κ_G","state":"partial"},{"id":"Layer 1","remaining":"dimension half of §1.1; §1.2 fibrations and recurrence; §1.3 cocenter basis and degree formula; §1.4","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§§3.1–3.4 Levi and adjoint reduction; §3.7 convolution bounds; §3.8 dimension theorem; §3.9 upper bound","state":"partial"},{"id":"Layer 4","remaining":"§4.1 and §4.7 beyond GL_n points; §4.3 Newton-cell comparison; §§4.5–4.6 cordial saturation","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"geometric correspondences (§6.1), chain spaces as loci, §6.3 dimension inequality, §6.4 beyond GL_n nonemptiness","state":"partial"},{"id":"Layer 7","remaining":"§§7.3–7.4 beyond GL_n points; §7.5 Levi image cover; §7.6","state":"partial"},{"id":"Layer 8","remaining":"§8.1 and §8.2; §8.3 dimension and beyond GL_n; §8.4","state":"partial"}],"readme_sha":"8ea3708d706e14ffab726128b0f49b5a50bae1f4c78db273d50db10cf55ce842","roadmap":"HeckeStacksAndLocalShtukasPartII","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: HeckeStacksAndLocalShtukasPartII

This file documents the status of the HeckeStacksAndLocalShtukasPartII roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done over Witt vectors, so the superbasic GL_h dimension formula is proved, and Layer 5 is done. Layers 0, 1, 3, 4, 6, 7 and 8 are partial. Apart from the mixed-characteristic GL_n spherical loci, every result is about points, mostly for GL_n. No flag locus has a computed dimension, and nothing has been proved for a general simple quasi-split G.

### Named results

- **Viehmann's superbasic dimension formula** ([`exists_dimension_wittSphericalLocus_wittSuperbasicElement_eq_of_monotone`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Dimension/Superbasic.html#TauCeti.ADLV.exists_dimension_wittSphericalLocus_wittSuperbasicElement_eq_of_monotone)): for b superbasic of slope m/h and increasing μ with Σμᵢ = m, dim X_μ(b) = ⟨ρ, μ − ν_b⟩ − (h−1)/2. Every determinant component and the closed locus X_≤μ(b) have the same dimension.
- **Viehmann's bound on chart index sets** ([`chartIndices_bound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumericalSemigroup/DimensionBound.html#TauCeti.ExtendedSemiModule.chartIndices_bound)): every extended semi-module for an increasing μ has 2|V| ≤ Σᵢ(2i+1−h)μᵢ − (h−1), with equality for the cyclic one of type μ. With [dim S_(A,φ) = |V|](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Dimension/Superbasic.html#TauCeti.ADLV.dimension_superbasicStratum), this gives the formula above.
- **He's basic criterion for shrunken elements of GL_n** ([`affineDeligneLusztigPoints_nonempty_iff_of_shrunken_of_isBasic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Shrunken.html#TauCeti.ADLV.affineDeligneLusztigPoints_nonempty_iff_of_shrunken_of_isBasic)): for basic b and shrunken w = x t^λ y, X_w(b) is nonempty exactly when κ(b) = −Σλᵢ and yx lies in no proper standard parabolic subgroup. It holds on points only, with no dimension statement.
- **Nonemptiness for GL_n** ([`affineDeligneLusztigPoints_nonempty_iff_of_hasNewtonSlopes`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/GeneralLinearGroup.html#TauCeti.ADLV.affineDeligneLusztigPoints_nonempty_iff_of_hasNewtonSlopes)): the spherical affine Deligne–Lusztig set of b and a decreasing μ is nonempty exactly when μ dominates the Newton vector of b.
- **He's parabolic factorization** ([`parabolicFactorization`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/ParabolicFactorization.html#RootPairing.Base.parabolicFactorization)): a shrunken w = x t^λ y splits as w₁w₂ with lengths adding, its γ lies above λ_w^♭♭, and its σ-support contains that of η_σ(w).

### Notable definitions and infrastructure

- **Dimension on perfect algebras**: [`dimension`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/Perfect/Dimension/Basic.html#TauCeti.FunctorOfPoints.Perfect.dimension) is the supremum of the transcendence degrees of points, and it agrees with Krull dimension in finite type. It now has [lower](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/Perfect/Dimension/Fiber.html#TauCeti.FunctorOfPoints.Perfect.dimension_add_le_dimension) and upper bounds by the dimensions of geometric fibres, as §0.5 requires.
- **Iwahori-level loci**: [`wittIwahoriLocus`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Iwahori.html#TauCeti.ADLV.wittIwahoriLocus) realizes X_w(b) as a locally closed locus in the Witt-vector affine flag variety of GL_n, whose points over perfect fields are the point locus.
- **Generic classes and cordiality**: [`IsGenericClass`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/GenericClass/Basic.html#TauCeti.ADLV.IsGenericClass) is the greatest class meeting IwI in the Newton order, and it is unique. For GL_n, [x t^λ is cordial](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/GenericClass/Cordial.html#TauCeti.ADLV.isCordial_inr_mul_inl), with generic class [t^λ].

### Roadmap coverage

- **Done:** Layer 2, over Witt vectors of a perfect field. Layer 5, in P∨, with descent left to §3.2.
- **Layer 0, partial:** §§0.1, 0.3 and 0.4 (for GL_n) are done. §0.5 now has GL_n flag loci and fibre dimension bounds in mixed characteristic, but no equal-characteristic branch and nothing beyond GL_n. §0.2's defect has not been compared with split ranks of J_b, and there is no general κ_G.
- **Layer 1, partial:** for GL_n, the nonemptiness half of §1.1 holds on points for all [minimal-length elements](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Terminal.html#TauCeti.ADLV.affineDeligneLusztigPoints_nonempty_iff_of_isTwistedTerminal). Its dimension half is missing. §1.2 holds on points. §1.3 has reduction polynomials but no basis T_O or degree formula. §1.4 is absent.
- **Layer 3, partial:** §§3.5–3.6 are done for GL_n in mixed characteristic. §§3.1–3.4 and §§3.7–3.9 are missing.
- **Layer 4, partial:** generic classes, cordiality and a root-theoretic [generic Newton point](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/ExtendedAffine/GenericNewtonPoint.html#RootPairing.Base.genericNewtonVector) are defined, and §4.7 holds for GL_n on points. §4.1 is proved only for GL_n on points. §4.3, §4.5 and §4.6 are missing.
- **Layer 6, partial:** He's chain spaces transfer nonemptiness on points, and a GL_n nonemptiness form of §6.4 exists. The geometric correspondences and §6.3 are missing.
- **Layer 7, partial:** §7.1 and §7.2 are done abstractly. §7.3 and the [§7.4 basic seed](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/FullSupport.html#TauCeti.ADLV.affineDeligneLusztigPoints_nonempty_iff_kottwitzInvariant_eq_of_isBasic) are done for GL_n on points. §§7.5–7.6 are missing.
- **Layer 8, partial:** only the nonemptiness half of §8.3, for GL_n on points.

## The frontier

- **Minimal-length flag dimension (§1.1)**: prove dim X_w(b) = ℓ(w) − ⟨ν_b, 2ρ⟩ for GL_n. Nonemptiness is settled on points, and the flag locus and fibre bounds exist.
- **Dimension in the basic shrunken theorem (§8.3)**: the GL_n nonemptiness criterion is proved. The dimension d_w(b) needs flag dimensions, the virtual upper bound of §3.9, and cordial saturation (§4.6).
- **Spherical dimension theorem (§§3.7–3.8)**: the superbasic input is now complete. The Levi and adjoint reduction of §§3.1–3.4 and the convolution fibre bounds are still missing.
- **Class polynomials (§1.3)**: there is no cocenter basis T_O and no degree formula against geometric dimension. §§4.6, 7.4 and 8.3 depend on it in general.
- **Beyond GL_n**: Layers 4, 7 and 8 are stated for simple quasi-split G, while everything proved is for GL_n, which is not simple. That needs a general κ_G and flag realization beyond GL_n.
