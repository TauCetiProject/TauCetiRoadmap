<!--tauceti-status:v1 {"roadmap":"TaubesGromov","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the convention comparison of §0.3; the SW⁰ nonvanishing equivalence for conjugate labels, which needs a Seiberg–Witten invariant","state":"partial"},{"id":"Layer 1","remaining":"a count-admissible J for all curves in bounded windows at once; regularity when c₁(N)[S] + χ(S) ≤ 0","state":"partial"},{"id":"Layer 2","remaining":"finitely many embedded images in each class, from §3.1 compactness, which the finiteness theorem assumes","state":"partial"},{"id":"Layer 3","remaining":"stable-map compactness adapter, incidence transversality for all curves, independence of the fixed-J count from points and cutoff, curve-path bifurcation models","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"uniformity of the Hermitian curvature theorem and the refined bound over compact families","state":"partial"},{"id":"Layer 6","remaining":"the §6.1 reconstruction of embedded support from actual limits, the Seiberg–Witten half of bad-class vanishing, point cutdowns","state":"partial"},{"id":"Layer 7","remaining":"the §7.8 coordinate laws beyond the normal-disc tube, moment quantization for actual slices, confined-limit classification, the moving-bundle fast block, finite reduction","state":"partial"},{"id":"Layer 8","remaining":"exhaustiveness, the constrained count and the full determinant comparison","state":"partial"},{"id":"Layer 9","remaining":"a Seiberg–Witten invariant, and the comparisons of §9.1, §9.2, §9.4 and §9.5","state":"partial"},{"id":"Layer 10","remaining":"the wall values of §10.4 in the canonical orientation","state":"partial"},{"id":"Layer 11","remaining":"h_can = sgn det(I − P) h_prod, generic-to-block localization, the Seiberg–Witten side of §11.3–§11.4","state":"partial"}],"readme_sha":"9d5fa7e4ef6d0fe312bfb75896e7cbaabe90a224d103c45144325c1b1c8476d4","roadmap":"TaubesGromov","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: TaubesGromov

This file documents the status of the TaubesGromov roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4, Taubes's plane vortices, is done. Taubes's count through points is defined. On the Seiberg–Witten side, the canonical solution is unique, nondegenerate and counted +1 at large r, and Taubes's Hermitian curvature theorem holds on closed symplectic manifolds. There is still no Seiberg–Witten invariant to compare with, so every layer other than Layer 4 is partial.

### Named results

- **Taubes's classification of plane vortices**: framed degree-m vortices are classified by their zero divisors, and their moduli space is diffeomorphic to Sym^mℂ ([`vortexModuliDiffeomorphSym`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/FramedGauge/SmoothDivisor.html#TauCeti.Vortex.SobolevFieldSpace.vortexModuliDiffeomorphSym)).
- **Taubes's canonical solution counts +1**: on a compact almost Kähler four-manifold the canonical solution is unique up to gauge for large r ([`exists_forall_ge_exists_gauge_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/Canonical/Uniqueness.html#TauCeti.OrthonormalFrameBundle.IsCanonicalConnection.exists_forall_ge_exists_gauge_eq)). Its linearization is invertible with index zero, and its determinant sign in the canonical orientation is +1 ([`exists_forall_detLineSign_gaugeFixedLinearizationCanonicalOrientation_canonicalSpinor_eq_one`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/Canonical/Sign.html#TauCeti.OrthonormalFrameBundle.exists_forall_detLineSign_gaugeFixedLinearizationCanonicalOrientation_canonicalSpinor_eq_one)).
- **Taubes's Hermitian curvature theorem**: on a closed symplectic four-manifold, for large r, every solution with bounded forcing has F(v, jv) ≤ C|v|² everywhere, and the refined anti-self-dual bound follows ([`exists_forall_apply_vecCons_self_apply_le_of_isLargeParameterSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/LargeParameter/Solution/Symplectic.html#TauCeti.SeibergWitten.exists_forall_apply_vecCons_self_apply_le_of_isLargeParameterSolution)).
- **Vanishing on torsion and nonpositive-area labels**: beyond an r₀ that does not depend on the label, the twisted equations have no solution when c₁(E) is a nonzero torsion class ([`exists_forall_ge_not_exists_solution_twist_of_isOfFinAddOrder`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/Canonical/Twist/Rigidity.html#TauCeti.OrthonormalFrameBundle.IsCanonicalConnection.exists_forall_ge_not_exists_solution_twist_of_isOfFinAddOrder)). The same holds when c₁(E) is nonzero of nonpositive area.
- **The count on a suspension is the Lefschetz zeta function**: on S¹ × Y_φ, Taubes's count summed over a period is a Lefschetz zeta coefficient. This holds for a block `J` and a return map nondegenerate up to the period. It also holds for degenerate maps through controlled perturbations, and there the count does not depend on the perturbation ([`finsum_taubesCount_circleCrossHom_congrDiffeotopy_eq_coeff_lefschetzZeta`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Suspension/Cross/TaubesCount/Perturbation.html#TauCeti.SmoothMappingTorus.finsum_taubesCount_circleCrossHom_congrDiffeotopy_eq_coeff_lefschetzZeta)).

### Notable definitions and infrastructure

- **Taubes's count Gr_J(A) through points** ([`taubesCount`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/EmbeddedCurve/TaubesCount.html#TauCeti.SmoothAlmostComplexStructure.taubesCount)) is the curve side of SW = Gr. Tori are weighted by labels read off their normal operators, and other components by incidence signs. The count is 1 for an embedded sphere and vanishes in bad classes.
- **The canonical orientation of the linearized Seiberg–Witten equations** ([`gaugeFixedLinearizationCanonicalOrientation`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/Spinor/Dirac/Linearization/CanonicalOrientation.html#TauCeti.SpinCStructure.gaugeFixedLinearizationCanonicalOrientation)) is induced from the complex-linear end of Taubes's path.
- **The relative Thom class of an embedded curve** ([`thomClass`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/EmbeddedCurve/Normal/ThomClass.html#TauCeti.EmbeddedPseudoholomorphicCurve.thomClass)) is Poincaré dual to [C]. It makes the first Chern class of the line dual to the limit cycle whenever a zero-charge limit lies on disjoint embedded curves.

### Roadmap coverage

**Layer 4 is done; all the others are partial.**

- **Layer 0** has `h_can`, the parity of d(e) and charge conjugation as far as determinant lines, where it changes the orientation by (−1)^((1−b₁+b⁺)/2). It lacks the §0.3 convention comparison and the nonvanishing statement for SW⁰, which needs an invariant.
- **Layer 1** can make finitely many disjoint images regular at once, but has no single count-admissible `J` for all curves.
- **Layer 2**'s finiteness theorem still assumes finitely many embedded images per class.
- **Layer 3** has the fixed-`J` count and the continuation of exceptional spheres along paths. It lacks independence of the points, the compactness adapter and the bifurcation models.
- **Layer 5** now has the Hermitian theorem, but not its uniformity over compact families.
- **Layers 6–8** lack the reconstruction of curves from actual limits, the rest of §7.8, the moving-bundle fast block, exhaustiveness and the determinant comparison.
- **Layer 9** has the canonical solution with its +1, the §9.3 chamber and the vanishing results, but no invariant.
- **Layers 10–11** lack the wall values of §10.4, the Wang comparison, generic-to-block localization and the Seiberg–Witten side of §11.4.

## The frontier

- **The trivial line in SW = Gr (§9.1).** The canonical solution is unique, nondegenerate and has sign +1. Remaining: a regular Seiberg–Witten count to place it in, which needs SeibergWittenTheory Layer 8, and a comparison of the canonical orientation with `h_can`.
- **Curves from actual limits (§6.1).** The Chern class identity holds once the support is known to lie in disjoint embedded curves. Remaining: proving that support for a large-r sequence of solutions, singular and multiply covered images included.
- **A count-admissible `J` (§1.3) and independence of the count (§3.3).** Remaining: passing from finitely many images to a residual set of `J` for all curves in bounded windows. Independence from the points and cutoff, and finiteness of images per class (§3.1), also remain.
- **Compact-family uniformity (§5.3).** Remaining: making the Hermitian and refined bounds uniform over compact families of metrics and almost complex structures.
- **The Wang orientation comparison (§11.2).** Remaining: h_can = sgn det(I − P) h_prod on S¹ × Y_φ, which the wall values of §10.4 also need.
