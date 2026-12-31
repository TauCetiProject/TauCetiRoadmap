<!--tauceti-status:v1 {"roadmap":"HeckeStacksAndLocalShtukasPartII","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.4–0.5 beyond GL_n in mixed characteristic (flag realization, equal characteristic, fibre bounds); defect vs split ranks; general κ_G","state":"partial"},{"id":"Layer 1","remaining":"§1.2 fibrations and dimension recurrence; §1.1 geometric theorem; §1.3 cocenter basis and degree formula; §1.4","state":"partial"},{"id":"Layer 2","remaining":"dim S_(A,φ) = |V| (§2.4) and the geometric superbasic dimension formula (§2.5)","state":"partial"},{"id":"Layer 3","remaining":"§§3.1–3.4 Levi and adjoint reduction; §3.7 convolution bounds; §3.8 dimension theorem; §3.9 upper bound","state":"partial"},{"id":"Layer 4","remaining":"§4.1 beyond point-level GL_n; §§4.2–4.7 generic Newton classes and cordiality","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"geometric correspondences (§6.1), chain spaces as loci, §6.3 dimension inequality, §6.4 cordial reduction","state":"partial"},{"id":"Layer 7","remaining":"§7.3 beyond GL_n; §7.4 basic seed beyond the cocenter comparison; §§7.5–7.6","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"8ea3708d706e14ffab726128b0f49b5a50bae1f4c78db273d50db10cf55ce842","roadmap":"HeckeStacksAndLocalShtukasPartII","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: HeckeStacksAndLocalShtukasPartII

This file documents the status of the HeckeStacksAndLocalShtukasPartII roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5, the double-flat bound and the parabolic factorization, is done. Layers 0–4, 6 and 7 are partial. Outside the mixed-characteristic GL_n spherical setting, every result so far is about points, and the only dimension statement is the superbasic one, which reduces dim X_μ(b) to its strata. Layer 8 has not begun.

### Named results

- **Nonemptiness for GL_n** ([`affineDeligneLusztigPoints_nonempty_iff_of_hasNewtonSlopes`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/GeneralLinearGroup.html#TauCeti.ADLV.affineDeligneLusztigPoints_nonempty_iff_of_hasNewtonSlopes)) — the affine Deligne–Lusztig set of b and a decreasing integral μ is nonempty exactly when μ dominates the Newton vector of b.
- **Viehmann's bound on chart index sets** ([`chartIndices_bound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumericalSemigroup/DimensionBound.html#TauCeti.ExtendedSemiModule.chartIndices_bound)) — every extended semi-module for an increasing μ has 2|V| ≤ Σᵢ(2i+1−h)μᵢ − (h−1), with equality for the cyclic one of type μ.
- **Viehmann's chart on points** ([`bijOn_wittChart`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Chart/Morphism.html#TauCeti.ExtendedSemiModule.bijOn_wittChart)) — over a perfect field, the chart is a bijection from the coordinates whose lattice has label (A,φ) onto all lattices with that label. As a consequence, [every stratum has a point](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Superbasic.html#TauCeti.ADLV.exists_mem_affineDeligneLusztigPoints_of_extendedSemiModule).
- **The unramified norm comparison for GL_n** ([`wittCyclicSphericalLocusIso`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Iterated/Norm.html#TauCeti.ADLV.wittCyclicSphericalLocusIso)) — the norm chain is an isomorphism from the cyclic spherical locus of a tuple (b₀,…,b_(d−1)) to the iterated spherical locus of its ordered norm for σ^d.
- **He's parabolic factorization** ([`parabolicFactorization`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/ParabolicFactorization.html#RootPairing.Base.parabolicFactorization)) — a shrunken w = x t^λ y splits as w₁w₂ with lengths adding. Its γ lies above λ_w^♭♭, and its σ-support contains that of η_σ(w).

### Notable definitions and infrastructure

- **Dimension on perfect algebras**: [`dimension`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/Perfect/Dimension/Basic.html#TauCeti.FunctorOfPoints.Perfect.dimension) is the supremum of the transcendence degrees of points, with ⊥ for the empty functor. It [agrees with Krull dimension](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FunctorOfPoints/Perfect/Dimension/Affine.html#TauCeti.FunctorOfPoints.Perfect.dimension_ι_comp_coyoneda_eq_ringKrullDim) for finite-type algebras.
- **Superbasic strata**: [`superbasicStratum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/LatticeStratification.html#TauCeti.ADLV.superbasicStratum) gives a [locally closed](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/LatticeStratification.html#TauCeti.ADLV.isLocallyClosed_superbasicStratumSet), disjoint stratification of each determinant component, and with it [dim X_μ(b) is the supremum of the stratum dimensions](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Dimension.html#TauCeti.ADLV.dimension_wittSphericalLocus_wittSuperbasicElement).
- **Virtual dimension**: [`virtualDimension`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/IwahoriWeyl/VirtualDimension.html#RootPairing.Base.virtualDimension) is d_w(v) for straight v, with a combinatorial [defect](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/IwahoriWeyl/Defect.html#RootPairing.defect). It is invariant under σ-conjugation.

### Roadmap coverage

- **Done:** Layer 5, in P∨, with descent left to §3.2.
- **Layer 0, partial:** §0.1 and §0.3 are done. §0.2 exists for classes of straight elements, but its defect has not been compared with split ranks of J_b. §0.4 covers GL_n on perfect algebras only. §0.5 has the perfect-algebra dimension theory for these loci. There is no flag-variety realization, no equal-characteristic branch and no fibre-dimension lower bound. §0.6 holds on points, with a combinatorial Levi Kottwitz homomorphism but no general κ_G.
- **Layer 1, partial:** §1.2 holds on points. §1.3 has reduction polynomials in the twisted cocenter, which [detect nonemptiness](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/TitsSystem/Reduction/Polynomial.html#TauCeti.TitsSystem.affineDeligneLusztigPoints_nonempty_iff_exists_mem_support) on points, and a dimension formula for any function satisfying the recursion. There is no cocenter basis T_O. §1.1 exists only as the GL_n straight-element criterion on points. §1.4 is absent.
- **Layer 2, partial:** §§2.1–2.3 are done. §2.4 has the chart morphism with open domain, bijective on perfect-field points, but not dim S_(A,φ) = |V|. §2.5 is reduced to the strata.
- **Layer 3, partial:** §3.5 and §3.6 are done for GL_n in mixed characteristic. §§3.1–3.4 and §§3.7–3.9 are missing.
- **Layer 4, partial:** the point-level GL_n case of §4.1 and GL_n straight elements. §§4.2–4.7 are missing.
- **Layer 6, partial:** He's chain spaces X₁–X₅ exist on points for Tits systems and [transfer nonemptiness](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Chain/Comparison.html#TauCeti.ADLV.affineDeligneLusztigPoints_nonempty_of_nonempty). The geometric correspondences, §6.3 and §6.4 are missing.
- **Layer 7, partial:** §7.1 now includes the [twisted-product comparison](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Levi/Strict.html#TauCeti.ADLV.TwistedProduct.toCell_bijective_of_strict). §7.2 is done abstractly. §7.3 is done for GL_n, with the strict-Newton-gap half proved for root data. §7.4 has only its twisted-cocenter comparison. §§7.5–7.6 are missing.
- **Untouched:** Layer 8.

## The frontier

- **Stratum dimension (§2.4)**: prove dim S_(A,φ) = |V| from the chart. Its domain is open in affine space and the chart is a monomorphism that is bijective on points. With Viehmann's bound, this would give the superbasic formula of §2.5.
- **Spherical dimension theorem (§§3.7–3.8)**: the iterated loci and the norm comparison exist. The convolution fibre bounds and the Levi reduction of §§3.1–3.4 do not.
- **Basic seed (§7.4)**: He's comparison of T_(a t^γ) with a twisted Coxeter element is in place. Deducing a nonzero basic-class coefficient needs the §1.3 degree statement, and the γ = 0 case needs finite Lang theory.
- **Geometric flag loci (§0.5)**: the index has no X_w(b) inside an affine flag variety. Without one, §1.2's fibrations and every flag dimension statement in Layers 1, 4, 6 and 8 remain out of reach.
- **Class polynomials (§1.3)**: the twisted cocenter is spanned by terminal elements, but no basis T_O or degree formula against geometric dimension exists.
