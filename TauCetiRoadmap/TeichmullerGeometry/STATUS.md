<!--tauceti-status:v1 {"roadmap":"TeichmullerGeometry","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"invariance of the boundary, PL approximation, Epstein, classification, topological Riemann–Hurwitz, PL-to-topological MCG bijectivity, converse model comparison, §0.5's automorphism step","state":"partial"},{"id":"Layer 1","remaining":"the space 𝒥(Σ) with its C^∞ topology, the integrability construction of §1.1, and the quotient Teich(Σ)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Mod± as π₀ Diff (§3.1), the orientation-reversing action and holomorphicity (§3.2), proper discontinuity (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"the polygon model and attaching word, the Euler number and commutator formula, the uniformizing holonomy (§§4.3–4.5)","state":"partial"},{"id":"Layer 5","remaining":"the Douady–Earle extension, Dehn–Nielsen–Baer, the smooth kernel theorem, sphere and torus mapping class groups, stabilizers","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"quasiconformal maps, measurable Riemann mapping, pants decompositions, Fenchel–Nielsen coordinates, Teichmüller's theorem and metric","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"bounded normal cores and marked regular covers, the pullback map, the open dense theorem (§§10.2–10.4)","state":"partial"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"d30e2d23618801a0ec79e11ac76ef42c279cc41a43931fc6a1b576f39e981aaa","roadmap":"TeichmullerGeometry","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: TeichmullerGeometry

This file documents the status of the TeichmullerGeometry roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several layers have a complete section: the isometry group of `ℍ` with isometry lifting (§0.4a), markings and their equivalence (§0.4), Layer 4's group-theoretic dictionary (§4.2) and Layer 10's index bound (§10.1). The automorphism kernel of §0.5 is proved for hyperbolic quotients, but its passage from holomorphic automorphisms is still missing. Teichmüller space as a quotient has not been built. Layers 2, 6, 8, 9 and 11 have no milestone proved.

### Named results

- **The Hurwitz-type index bound.** In any proper discrete overgroup in `PGL₂(ℝ)`, a genus-`g` surface group has finite index between `2` and `168(g − 1)` ([`isFiniteRelIndex_map_toPGL_and_relIndex_bounds`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/OvergroupIndex.html#Subgroup.isFiniteRelIndex_map_toPGL_and_relIndex_bounds)).
- **Isometry lifting between hyperbolic quotients.** An isometry `ℍ/Γ₁ → ℍ/Γ₂` between quotients by discrete torsion-free groups lifts to an element of `PGL₂(ℝ)` that conjugates `Γ₁` to `Γ₂` ([`exists_pgl_lift`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry/Quotient.html#IsometryEquiv.exists_pgl_lift)). The lift rests on [`Isom(ℍ) ≃ PGL₂(ℝ)`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Isometry.html#TauCeti.UpperHalfPlane.pglEquivIsometryEquiv).
- **Rigidity of isometries homotopic to the identity.** Let the group have at least three limit points. Then a quotient isometry homotopic to the identity is the identity ([`eq_refl_of_homotopic_id_of_three_le_encard_limitSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Rigidity.html#IsometryEquiv.eq_refl_of_homotopic_id_of_three_le_encard_limitSet)). It rests on [trivial centralizers](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/Centralizer.html#Subgroup.centralizer_map_toPGL_eq_bot_of_three_le_encard_limitSet).
- **Marked tori.** Normalized tori with their ordered period classes admit a marking-preserving biholomorphism [exactly when their parameters in `ℍ` agree](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/MarkedTorus.html#UpperHalfPlane.exists_biholomorph_preserving_torusPeriodClass_iff). Unmarked, they are biholomorphic [exactly when the parameters are `SL(2, ℤ)`-related](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/ComplexTorus/Classification.html#UpperHalfPlane.nonempty_biholomorph_iff_exists_smul_eq).
- **The crossing-length inequality.** Take two translations of a discrete torsion-free group whose axes cross. The product of the hyperbolic sines of their half-lengths with the sine of the crossing angle is at least one ([`one_le_sinh_half_translationLength_mul_sinh_half_translationLength_mul_sin`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/CrossingLength.html#TauCeti.UpperHalfPlane.one_le_sinh_half_translationLength_mul_sinh_half_translationLength_mul_sin)). It gives §7.1's [lower bound `2 arsinh(1/sinh(B/2))`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Fuchsian/CrossingLength.html#TauCeti.UpperHalfPlane.two_mul_arsinh_one_div_sinh_le_translationLength).

### Notable definitions and infrastructure

- **Marked Riemann surfaces.** [`MarkedRiemannSurface`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Marking.html#TauCeti.MarkedRiemannSurface) carries the marking, and the [complex structure it pulls back](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/RiemannSurface/Marking.html#TauCeti.MarkedRiemannSurface.pullbackComplexStructure) to the reference surface is attached to it. Marked equivalence is equality of these structures up to `Diff₀(Σ)`, the relation `Teich(Σ)` is built from.
- **Topological and PL mapping class groups.** [`MappingClassGroupFull`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Isotopy/MappingClassGroup.html#TauCeti.MappingClassGroupFull) is where Dehn–Nielsen–Baer and the sphere and torus computations are to be stated. [`MappingClassGroupPL`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/Isotopy/MappingClassGroup/PL.html#TauCeti.MappingClassGroupPL) maps to it.

### Roadmap coverage

- **Layer 0** is partial.
  - Done: PL structures, branched covers with their degree, both mapping class groups, the half-space model, the finite CW type of punctured spaces, §0.4a, and §0.4's marked equivalence.
  - Partly done: §0.5's hyperbolic rigidity is proved.
  - Not done: invariance of the boundary, PL approximation, Epstein's theorems, the classification, topological Riemann–Hurwitz, bijectivity of the PL-to-topological map, the converse model comparison, and §0.5's automorphism-to-isometry step.
- **Layer 1** is partial. Markings pull back complex structures, and equivalence is characterized through them. Still missing are the space `𝒥(Σ)` with its `C^∞` topology, the integrability construction of §1.1, and the quotient `Teich(Σ)`.
- **Layer 3** is partial. Only the orientation-preserving change of reference on marked classes has landed. It is invariant under isotopy.
- **Layer 4** is partial: §4.2 is done.
- **Layer 10** is partial: §10.1 is done.
- **Layer 5** is partial. It has the conformal barycentre ([`existsUnique_circle_conformalBarycenter`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/UnitDisc/ConformalBarycenter.html#MeasureTheory.Measure.existsUnique_circle_conformalBarycenter)) and harmonic-measure naturality, and it classifies maps of tori up to homotopy by their action on homology.
- **Layer 7** is partial.
  - Done: almost-everywhere Wirtinger derivatives, the constant-coefficient Beltrami equation, a Hölder estimate for the Cauchy transform, the dilatation of affine torus maps, §7.1's crossing bound, and length minimality of closed geodesics.
  - Not done: quasiconformal maps, the measurable Riemann mapping theorem, pants decompositions, Fenchel–Nielsen coordinates, and Teichmüller's theorem and metric.
- **Layers 2, 6, 8, 9 and 11** have no milestone proved.

## The frontier

- **The automorphism kernel (§0.5).** Rigidity for isometries homotopic to the identity is proved. What remains is to show that a holomorphic automorphism of a closed surface of genus at least two is an isometry of its hyperbolic metric. This needs ComplexCurveModuli's unique hyperbolic metric.
- **Teichmüller space as a quotient (§§1.1–1.2).** Marked equivalence is already phrased through pulled-back structures. What remains is to build `𝒥(Σ)` with its `C^∞` topology, the quotient by `Diff₀(Σ)` and its bijection with marked classes.
- **Bounded normal cores and marked regular covers (§10.2).** The index bound and trivial centralizers are in place. What comes next is the deck dictionary for regular covers of degree up to `168(g − 1)`.
- **The Douady–Earle extension (§5.2).** The barycentre is done. What remains is the extension of a circle homeomorphism, together with its homeomorphism, regularity and naturality properties.
- **The measurable Riemann mapping theorem (§7.4).** The tree has the Beurling operator on `Lᵖ` for `1 < p < ∞` ([`beurlingLp`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Wirtinger/Beurling/Basic.html#TauCeti.beurlingLp)) and Riesz–Thorin interpolation, so the earlier blocker is gone. Quasiconformal maps and the theorem itself have not landed.
