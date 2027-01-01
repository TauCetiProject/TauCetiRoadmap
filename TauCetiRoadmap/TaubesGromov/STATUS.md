<!--tauceti-status:v1 {"roadmap":"TaubesGromov","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the convention comparison of §0.3; the SW⁰ nonvanishing equivalence for conjugate labels, which needs a Seiberg–Witten invariant","state":"partial"},{"id":"Layer 1","remaining":"a count-admissible J for all curves in bounded windows at once; regularity when c₁(N)[S] + χ(S) ≤ 0","state":"partial"},{"id":"Layer 2","remaining":"finitely many embedded images in each class, from §3.1 compactness, which the finiteness theorem assumes","state":"partial"},{"id":"Layer 3","remaining":"stable-map compactness adapter, incidence transversality for all curves, independence of the fixed-J count from points and cutoff, curve-path bifurcation models","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"uniformity of the Hermitian curvature theorem and the refined bound over compact families","state":"partial"},{"id":"Layer 6","remaining":"the §6.1 reconstruction of embedded support from actual limits, the Seiberg–Witten half of bad-class vanishing, point cutdowns","state":"partial"},{"id":"Layer 7","remaining":"the §7.8 coordinate laws beyond the disc foliation, moment quantization for actual slices, confined-limit classification, the moving-bundle fast block, finite reduction","state":"partial"},{"id":"Layer 8","remaining":"exhaustiveness, the constrained count and the full determinant comparison","state":"partial"},{"id":"Layer 9","remaining":"independence of the signed Seiberg–Witten count from perturbation and metric, and the comparisons of §9.1, §9.2, §9.4 and §9.5","state":"partial"},{"id":"Layer 10","remaining":"the wall values of §10.4 in the canonical orientation","state":"partial"},{"id":"Layer 11","remaining":"h_can = sgn det(I − P) h_prod, generic-to-block localization, the Seiberg–Witten side of §11.3–§11.4","state":"partial"}],"readme_sha":"9d5fa7e4ef6d0fe312bfb75896e7cbaabe90a224d103c45144325c1b1c8476d4","roadmap":"TaubesGromov","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: TaubesGromov

This file documents the status of the TaubesGromov roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4, Taubes's plane vortices, is done. Both sides of SW = Gr now have counts. Taubes's count of curves through points is defined, and so is a signed count of Seiberg–Witten solutions in the canonical orientation, which equals 1 for the canonical `Spinᶜ` structure at large r. That count is not yet shown independent of the perturbation and metric, so no invariants are compared, and every other layer is partial.

### Named results

- **The canonical class counts +1** — on a closed almost Kähler four-manifold, for large r Taubes's canonical solution is unique up to gauge and nondegenerate, and the canonical `Spinᶜ` structure counts exactly 1 ([`exists_forall_ge_canonicalMonopoleCount_eq_one`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/Canonical/Count.html#TauCeti.OrthonormalFrameBundle.IsCanonicalConnection.exists_forall_ge_canonicalMonopoleCount_eq_one)).
- **Taubes's classification of plane vortices** — framed degree-m vortices are classified by their zero divisors, and their moduli space is diffeomorphic to Sym^mℂ ([`vortexModuliDiffeomorphSym`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/FramedGauge/SmoothDivisor.html#TauCeti.Vortex.SobolevFieldSpace.vortexModuliDiffeomorphSym)).
- **Taubes's Hermitian curvature theorem** — on a closed symplectic four-manifold, for large r, every solution with bounded forcing on a `Spinᶜ` structure has F(v, jv) ≤ C|v|² everywhere, and the refined anti-self-dual bound follows ([`exists_forall_circleCurvature_apply_vecCons_self_apply_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/LargeParameter/CurvatureBounds.html#TauCeti.SpinCStructure.exists_forall_circleCurvature_apply_vecCons_self_apply_le)).
- **Vanishing on torsion and nonpositive-area labels** — beyond an r₀ that does not depend on the label, there are no solutions when c₁(E) is a nonzero torsion class ([`exists_forall_ge_not_exists_solution_twist_of_isOfFinAddOrder`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/Canonical/Twist/Rigidity.html#TauCeti.OrthonormalFrameBundle.IsCanonicalConnection.exists_forall_ge_not_exists_solution_twist_of_isOfFinAddOrder)), and none when it is nonzero of nonpositive area.
- **The count on a suspension is the Lefschetz zeta function** — on S¹ × Y_φ, Taubes's count summed over a period is a Lefschetz zeta coefficient. This holds for a block `J`, and for degenerate return maps through perturbations independent of the choice ([`finsum_taubesCount_circleCrossHom_congrDiffeotopy_eq_coeff_lefschetzZeta`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Suspension/Cross/TaubesCount/Perturbation.html#TauCeti.SmoothMappingTorus.finsum_taubesCount_circleCrossHom_congrDiffeotopy_eq_coeff_lefschetzZeta)).

### Notable definitions and infrastructure

- **Taubes's count Gr_J(A) through points** ([`taubesCount`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/EmbeddedCurve/TaubesCount.html#TauCeti.SmoothAlmostComplexStructure.taubesCount)) is the curve side of SW = Gr. Tori are weighted by labels from their normal operators, other components by incidence signs.
- **The signed Seiberg–Witten count** ([`canonicalMonopoleCount`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/Bundle/Configuration/Count.html#TauCeti.SpinCStructure.canonicalMonopoleCount)) sums canonical signs over gauge classes of solutions. An invariance theorem would make it SW⁰.
- **The divisor line O(Σ mᵢCᵢ)** of disjoint embedded curves ([`divisorEquations`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/EmbeddedCurve/DivisorLine.html#TauCeti.EmbeddedPseudoholomorphicCurve.divisorEquations)) has first Chern class dual to Σ mᵢ[Cᵢ]. With the classification of line bundles by c₁, it identifies the line of a limit supported on such curves.

### Roadmap coverage

**Layer 4 is done; all the others are partial.**

- **Layer 0** has `h_can`, the parity of d(e), and charge conjugation on determinant lines, including the sign (−1)^((1−b₁+b⁺)/2) in the canonical orientation. It lacks the §0.3 convention comparison, and the nonvanishing statement for SW⁰, which needs an invariant.
- **Layers 1–3** have the embedded normal operators, the weights and the fixed-`J` count. They lack a count-admissible `J` for all curves, finiteness of images per class, the compactness adapter, independence from the points and the bifurcation models.
- **Layer 5** has the coarse bounds, monotonicity and the Hermitian theorem, not uniform over compact families.
- **Layer 6** has weak limits with density and Hausdorff bounds, and the line of a limit under the embedded-support hypothesis. The reconstruction of that support, bad-class vanishing on the Seiberg–Witten side and point cutdowns are missing.
- **Layers 7–8** have the disc foliation near a curve and much of the vortex normal model. They lack the rest of §7.8, the moving-bundle fast block, finite reduction, exhaustiveness and the determinant comparison.
- **Layer 9** has the canonical count 1, the §9.3 chamber and the vanishing results, but no invariant.
- **Layers 10–11** lack the wall values of §10.4, the Wang comparison, generic-to-block localization and the Seiberg–Witten side of §11.4.

## The frontier

- **An invariant for the trivial line (§9.1).** The canonical `Spinᶜ` structure counts 1 at large r. Remaining: the count's independence of the perturbation and the metric, which needs SeibergWittenTheory Layer 8, and a comparison of the canonical orientation with `h_can`.
- **Curves from actual limits (§6.1).** Weak limits exist, and the line of a limit is O(Σ mᵢCᵢ) once the support lies on disjoint embedded curves. Remaining: proving that a large-r sequence of solutions has such support, singular and multiply covered images included.
- **A count-admissible `J` (§1.3) and independence of the count (§3.3).** Remaining: a residual set of `J` regular for all curves in bounded windows, not just finitely many images, and finiteness of images per class (§3.1).
- **Compact-family uniformity (§5.3).** Remaining: making the Hermitian and refined bounds uniform over compact families of metrics and almost complex structures.
- **The Wang orientation comparison (§11.2).** Remaining: h_can = sgn det(I − P) h_prod on S¹ × Y_φ, which the wall values of §10.4 also need.
