<!--tauceti-status:v1 {"roadmap":"MeanWidthAndCauchyFormulas","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: define the width function, prove w_K = h_{K−K} and w_K ≥ 0, and identify the diameter as the largest width","state":"partial"},{"id":"Layer 2","remaining":"parallelepiped criterion for ½(K − K) and the Rogers–Shephard inequality; no reported material bears on it","state":"unassessed"},{"id":"Layer 3","remaining":"meanWidth and its properties, the spherical constant m_d and zonotopes, and the plane formula; needs 1.2","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"51a7a9c58a764294ff76344f6021ee878da6208da20ff6c977da5ce21d168e27","roadmap":"MeanWidthAndCauchyFormulas","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: MeanWidthAndCauchyFormulas

This file documents the status of the MeanWidthAndCauchyFormulas roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening step has landed: the support function of a compact set and its basic calculus (Layer 1.1). Widths and diameters, the difference body, mean width, Crofton's and Cauchy's formulas, and the bound for decompositions of the identity have not begun as far as the reported material shows.

### Named results

None of the roadmap's headline theorems (Cauchy's perimeter formula, Barbier's theorem, Crofton's formula for curves, the cube bound for mean width, Rogers–Shephard) has landed yet.

### Notable definitions and infrastructure

- **The real support function** — [`Set.realSupportFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SupportFunction.html#Set.realSupportFunction) takes the extended-real support function for the inner product to the reals, so that `h_K(u)` can be added, integrated over the sphere and compared, which is what every later layer does with it.
- **The support-function calculus of Layer 1.1** — on nonempty compact sets the supremum [is attained](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SupportFunction.html#IsCompact.isGreatest_realSupportFunction), `h` is [additive under Minkowski sums](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SupportFunction.html#Set.realSupportFunction_add_of_bddAbove), positively homogeneous and turns negation of the set into negation of the direction, and a set inside the ball of radius `R` has an [`R`-Lipschitz support function](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SupportFunction.html#Set.abs_realSupportFunction_sub_le_of_subset_closedBall). The Lipschitz bound is what will make `h_K` continuous, and so integrable, on the sphere in Layer 3.

### Roadmap coverage

Layer 1 is partial: everything 1.1 asks for is proved, as separate lemmas rather than the single `realSupportFunction_spec` the README names (TauCeti#53132), while 1.2 (the width function, `w_K = h_{K−K}` and the diameter as the largest width) has not started. Layers 3, 4 and 5 are untouched; they are built on the width function and mean width, which do not yet exist. Layer 2 (the parallelepiped criterion for the difference body and Rogers–Shephard) does not depend on Layer 1, and nothing in the reported material bears on it, so it is left unassessed.

## The frontier

- **Width and diameter (1.2)** — define `widthFunction`, show `w_K = h_{K−K}` and `w_K ≥ 0`, and show the diameter of a nonempty compact set is its largest width on the unit sphere in a nontrivial space. The needed support-function facts are all in place.
- **Mean width and its basic properties (3.1)** — define `meanWidth` against Tau Ceti's uniform sphere law and prove it is twice the average support function, additive, homogeneous, monotone and invariant under rigid motions. Needs 1.2.
- **The spherical constant and the plane formula (3.2, 3.3)** — the average of `|⟪e, u⟫|` over the sphere, the mean width of zonotopes, and mean width in `ℂ` as `(1/π) ∫₀^{2π} h_K(e^{iθ}) dθ`, which feeds Cauchy's formula.
- **The difference body (Layer 2)** — the parallelepiped criterion for `½(K − K)` and the Rogers–Shephard inequality `vol(K − K) ≤ C(2n, n) vol(K)`; both depend only on Mathlib and Tau Ceti's gauge lemma, so they can proceed alongside the rest.
- **Crofton and Cauchy (Layer 4)** — Crofton's formula for curves, then Cauchy's perimeter formula and Barbier's theorem in the plane, once Layer 3 supplies mean width and `m_d`.
