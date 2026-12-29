<!--tauceti-status:v1 {"roadmap":"GeometricSatakeAndFusion","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer GS0","remaining":"loop spaces, Hecke stack and BD Grassmannian over the divisor base; properness of the resolution; effective v-descent; determinant line on Gr_{≤μ}; Keel locus; projectivity","state":"partial"},{"id":"Layer GS1","state":"untouched"},{"id":"Layer GS2","remaining":"everything except the parity-degeneration algebra of 2.2: the Satake category, convolution, duals, one-leg equivalence","state":"partial"},{"id":"Layer GS3","remaining":"clopen even/odd decomposition of the Hecke stack, the fusion product itself, finite-set functoriality and Weil realization","state":"partial"},{"id":"Layer GS4","remaining":"bounded adjoints, Hopf reconstruction, rational semisimplicity, generic reductivity, geometric rank-one identification, the Satake equivalence","state":"partial"}],"readme_sha":"a547b2f11b1715384c3a5a54880be8b39c5b8c2ef0fd55bbc59c644547dbbe05","roadmap":"GeometricSatakeAndFusion","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: GeometricSatakeAndFusion

This file documents the status of the GeometricSatakeAndFusion roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** GS0 has a substantial Witt vector Grassmannian of GL_n. It is an fpqc sheaf of lattices on perfect rings, with closed Schubert bounds and a Demazure resolution that is a perfect scheme satisfying the valuative criterion. Missing are properness, the determinant line on Gr_{≤μ}, projectivity and all curve geometry: loop groups over the divisor base, the Beilinson–Drinfeld Grassmannian and the Hecke stack. GS2, GS3 and GS4 have only algebraic ingredients. GS1 has not begun.

### Named results

- **The Demazure resolution as a perfect scheme** — on perfect algebras, D_μ [is a Zariski sheaf with corepresentable open charts](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Witt/Demazure/Resolution/Representable.html#TauCeti.AffineGrassmannian.isLocallyCorepresentable_perfectAlgebraWittDemazureResolution), built as a tower with Grassmannian fibres. Its map to Gr_{≤μ} [is an isomorphism over the exact type](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Witt/Demazure/Resolution/Basic.html#TauCeti.AffineGrassmannian.isIso_whiskerLeft_fromPreimage_schubertCellWittLatticeSubfunctor).
- **The valuative criterion for Schubert bounds** — for a perfect valuation ring V with fraction field K, [Gr_{≤μ}(V) → Gr_{≤μ}(K)](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Witt/ValuativeCriterion.html#TauCeti.AffineGrassmannian.schubertWittLatticeSubfunctor_map_bijective_of_valuationRing) is bijective, and so is [the same map for the resolution](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Witt/ValuativeCriterion.html#TauCeti.AffineGrassmannian.wittDemazureResolution_map_bijective_of_valuationRing).
- **Zhu's finite-jet presentation** — rigidified lattices of determinant p^N [are represented by the perfection of a finitely presented 𝔽_p-algebra](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Witt/FiniteJet/Functor.html#TauCeti.AffineGrassmannian.rigidifiedWittLatticeCorepresentableBy), and the Grassmannian [is their fpqc quotient by GL_n(W_h)](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Witt/FiniteJet/Torsor.html#TauCeti.AffineGrassmannian.existsUnique_rigidifiedWittLatticeForget_comp_eq).
- **Descent along contractions** — if f_*O_X = O_Y, pullback of vector bundles [is fully faithful](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/Contraction/VectorBundle.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.fullyFaithfulPullback), with descended bundles characterised by local freeness over the target. Perfections of universally closed maps with geometrically connected fibres [satisfy this hypothesis](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Frobenius/ConnectedFibers.html#AlgebraicGeometry.Scheme.Hom.isIso_app_perfection_of_geometricallyConnected).
- **Overgroups of the torus in SL₂** — over every field, [the smooth connected closed subgroups of SL₂ containing the diagonal torus](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SpecialLinear/DiagonalTorus/RankOne/Overgroup.html#TauCeti.SpecialLinear.smoothCommHopfAlgProperty_and_connectedSpace_and_le_diagonalTorusDefiningIdeal_one_iff) are the torus, the two Borels and SL₂.

### Notable definitions and infrastructure

- **The Witt lattice functor** ([`wittLatticeFunctor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Witt/FunctorOfLattices.html#TauCeti.AffineGrassmannian.wittLatticeFunctor)): finite projective W(A)-lattices in W(A)[1/p]ⁿ. On perfect rings it [is an fpqc sheaf](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Witt/Descent.html#TauCeti.AffineGrassmannian.isSheaf_perfectWittLatticeFunctor), and every Schubert statement lives on it.
- **The v-topology on perfect affine schemes** ([`perfectVTopology`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Perfect/V.html#TauCeti.perfectVTopology)): W and W_n are sheaves for it, and Witt bundles [descend their morphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/WittBundle.html#TauCeti.isPrestack_wittBundle) along it. The v-sheaf statements of 0.16 and 0.22 need this site.
- **The determinant line of a Demazure filtration** ([`Ideal.DemazureFiltration.detLine`](https://taucetiproject.org/docs/TauCeti/RingTheory/Filtration/Demazure/DeterminantLine.html#Ideal.DemazureFiltration.detLine)): the tensor product of the determinants of the graded pieces. It commutes with base change, and its standard sections [generate it exactly over the exact-type locus](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Witt/Demazure/DeterminantLine.html#TauCeti.AffineGrassmannian.lattice_mem_schubertCellWittLatticeSubfunctor_iff_span_eq_top).

### Roadmap coverage

**GS0 is partial.**
- **Done:** torsion types (0.17) and Zhu's presentation with its GL_n(W_h)-torsor (0.18).
- **0.20:** the resolution is a perfect scheme and satisfies the valuative criterion, but it is not yet stated to be proper.
- **0.21:** fibres are connected with constant functions; higher cohomology is not treated.
- **0.22:** finite projective W_m-modules descend effectively along fpqc covers. Along v-covers only morphisms descend.
- **0.23:** the general contraction criterion is in place but has not been applied to the resolution.
- **0.26:** line bundles on perfections come from finite stages, and a divisor form of Keel's criterion holds. The exceptional locus and Stein descent are missing.
- **Missing:** 0.1–0.15 over the divisor base, the determinant line on Gr_{≤μ} (0.24), positivity (0.25), projectivity (0.27), and the integral and parahoric families.

**GS1 is untouched.**

**GS2 is partial** only through the parity-degeneration algebra of 2.2: [finite projective total cohomology from a parity filtration](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/ParityFiltration.html#CategoryTheory.Functor.finiteProjectiveModules_directSum_shift_obj_of_parity).

**GS3 is partial:** [coweight parity](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/Vector/Parity.html#RootPairing.coweightParity) and Koszul-sign-corrected symmetries cover the algebra of 3.3–3.4. There is no fusion product.

**GS4 is partial:**
- **Done:** 4.12, [flat-module integral recovery](https://taucetiproject.org/docs/TauCeti/RingTheory/Localization/Away/LinearMap.html#LinearMap.bijective_of_injective_lTensor_quotient_of_bijective_lTensor_away_of_flat).
- **4.9 is essentially done.** For a Noetherian algebra over a perfect ring, the subalgebra of p^n-th powers [is reduced for some n](https://taucetiproject.org/docs/TauCeti/Algebra/CharP/Frobenius/Range.html#TauCeti.exists_isReduced_iterateFrobeniusRange); together with the overgroup classification, this covers the item. Non-connected extensions are not clearly treated.
- **4.10:** the characteristic-two invariant count is done.
- **4.6:** dominant weights are finitely generated.
- **Not begun:** the Tannakian core, 4.1–4.5 and 4.7.

## The frontier

- **Properness of the Witt resolution (0.20–0.21):** representability and the valuative criterion are proved. Still to do: properness of D_μ → Gr_{≤μ} as a morphism, and RΓ(O) = k on fibres.
- **The determinant line on Gr_{≤μ} (0.23–0.24):** contraction descent exists in general. Applying it needs Gr_{≤μ} as a perfect scheme and f_*O = O for the resolution. Effective v-descent of Witt bundles is also still open.
- **Keel's criterion and projectivity (0.25–0.27):** the divisor form of semiampleness is in place. Still missing: the exceptional-locus statement, positivity of the determinant line and the boundary pushouts.
- **Geometric rank-one identification (4.10):** the group-theoretic inputs are in the tree. The rest needs the Satake category and convolution of GS2.
- **Loop v-sheaves and the local Hecke stack (0.1–0.3):** no loop groups over B⁺_D exist. They block the even/odd decomposition of 3.3, the fusion product and all of GS1.
