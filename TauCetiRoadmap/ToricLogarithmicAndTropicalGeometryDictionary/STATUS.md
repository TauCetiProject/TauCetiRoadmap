<!--tauceti-status:v1 {"roadmap":"ToricLogarithmicAndTropicalGeometryDictionary","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"toric stacks of stacky fans; needs stacky fans and quotient stacks from supplier roadmaps","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"§3.1 Checks and the Delzant facet-ideal comparison; §§3.2–3.7 (fan structures, integral tropical manifolds, monodromy, MPL functions, positivity, simplicity)","state":"partial"},{"id":"Layer 4","remaining":"open gluing data, maximally degenerate Calabi–Yau spaces, slab functions, local models and exists_localModel_centralFibre","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"873d25d3ffc0ac5a0cb5b2a13c49b02450f1bc8512c597fb277e3705db2f5693","roadmap":"ToricLogarithmicAndTropicalGeometryDictionary","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: ToricLogarithmicAndTropicalGeometryDictionary

This file documents the status of the ToricLogarithmicAndTropicalGeometryDictionary roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first section of Layer 3 has landed: the monoid ring of a fan, with its basis, its projections to cones, its lineality splitting and its comparison with the Stanley–Reisner ring. Toric stacks, Cox presentations, integral tropical manifolds, the Gross–Siebert data, log and punctured geometry, and superforms and δ-forms have not begun.

### Named results

- **The fan ring of a regular fan is its Stanley–Reisner ring** — sending `x_ρ` to `z^(u_ρ)` identifies the polynomial ring on the rays, modulo the monomials of sets of rays in no common cone, with the monoid ring of the fan ([`Fan.IsRegular.stanleyReisnerEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/FanRing/StanleyReisner.html#TauCeti.Toric.Fan.IsRegular.stanleyReisnerEquiv), from the general [`FanRing.stanleyReisnerEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/FanRing/StanleyReisner.html#TauCeti.Toric.FanRing.stanleyReisnerEquiv) for freely generated families).
- **Joint injectivity of the cone projections** — an element of the fan ring of a finite family of cones vanishes once its restrictions to the maximal cones do, so `Spec R[Σ]` is covered by the affine toric pieces ([`FanRing.eq_zero_of_forall_maximal_toMember_eq_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/FanRing/Cone.html#TauCeti.Toric.FanRing.eq_zero_of_forall_maximal_toMember_eq_zero)).
- **The lineality splitting** — if every member contains the summand `L` of `N ≃ L × Q`, the fan ring is `R[L]` tensored with the fan ring of the slices, which is Chan–Leung–Ma's product decomposition ([`FanRing.tensorEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/FanRing/Lineality.html#TauCeti.Toric.FanRing.tensorEquiv)).
- **The monomial basis** — when the members meet in faces, the monomials `z^p` of the support form an `R`-basis, so the presentation agrees with the free-module description ([`FanRing.basis`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/FanRing/Basic.html#TauCeti.Toric.FanRing.basis)).

### Notable definitions and infrastructure

- **The monoid ring of a fan** ([`FanRing`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/FanRing/Basic.html#TauCeti.Toric.FanRing)) is defined by its presentation for an arbitrary family of submonoids. Its universal property ([`FanRing.lift`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/FanRing/Basic.html#TauCeti.Toric.FanRing.lift)) is the entry point for the local models of 4.4, whose central fibre is meant to be this ring.
- **Meeting in faces** ([`MeetInFaces`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/FanRing/Basic.html#TauCeti.Toric.MeetInFaces)) is the one hypothesis the theory needs. Because it is stated for families of submonoids rather than strongly convex fans, cones with lineality, single cones and slices are all covered.
- **Squarefree monomial ideals** ([`squarefreeMonomialIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal/SquarefreeMonomial.html#TauCeti.MvPolynomial.squarefreeMonomialIdeal)) come with a membership criterion. That criterion now also shows the facet Stanley–Reisner ideal of a Delzant polytope is monomial ([`mem_stanleyReisnerIdeal_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Delzant/FacetRing/Basic.html#TauCeti.Toric.mem_stanleyReisnerIdeal_iff)).

### Roadmap coverage

Layer 3 is partial. In §3.1 the algebra structure, monomial basis, projections, joint injectivity, lineality splitting, single-cone case and regular Stanley–Reisner comparison are all proved. Two parts of §3.1 are still open: the computed Checks and the identification with the Delzant facet ideal. §§3.2–3.7 are untouched, and the tree index holds no fan structures, integral tropical manifolds, monodromy, multivalued piecewise linear functions or monodromy polytopes. Layers 1, 2 and 4–8 are untouched. The index has no toric stacks, stacky fans, Cox presentations, virtual resolutions, open gluing data, slab functions, Artin fans, log curves, punctured maps, superforms, supercurrents, tropical δ-forms or essential skeleta. The only `deltaForm` in the tree is an unrelated double-coset construction.

## The frontier

- **Finish §3.1** — pin the computed Checks (`R[x, y]/(xy)` for the two rays of ℝ, `R[x, y, u, v]/(xu, yv)` for the four quadrants, `R[x, y, w]/(xyw)` for ℙ², the non-regular cone spanned by `(1, 0)` and `(1, 2)`). Then identify the ray Stanley–Reisner ideal of the normal fan of a Delzant polytope with the facet ideal `TauCeti.Toric.stanleyReisnerIdeal`.
- **Strictly convex piecewise linear functions and the local model** — `IsStrictlyConvexOnFan` (3.4) and `exists_localModel_centralFibre` (4.4): modulo `q`, the lattice points above the graph of φ give `k[Σ]`. The fan ring and its basis are now in place for this.
- **Fan structures and integral tropical manifolds (3.2)** — the first object of the Gross–Siebert lane, built on the integral-affine polyhedral bases of ScatteringDiagrams. Monodromy, polarizations, positivity and simplicity (3.3–3.7) all wait on it.
- **Toric stacks (1.1)** — `[X(Σ)/G_β]` for a stacky fan. The tree index holds no stacky fans or quotient stacks, so this waits on ConeComplexesAndSubdivisions §2.5 and SchemeAndStackFoundations §1.21.
- **Superforms on `ℝ^r` (7.1)** — independent of the other groups and resting only on Mathlib's exterior algebra, test functions and distributions. It is a self-contained place to open Layers 7–8.
