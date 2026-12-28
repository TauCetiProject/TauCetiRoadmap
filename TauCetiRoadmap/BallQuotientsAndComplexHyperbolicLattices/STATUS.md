<!--tauceti-status:v1 {"roadmap":"BallQuotientsAndComplexHyperbolicLattices","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Ad vs the supplier's Ad on sl(n+1) (1.2); comparison of P = N⋊(M×A) with the supplier's minimal parabolic datum (1.5)","state":"partial"},{"id":"Layer 2","remaining":"uniqueness of invariant Kähler forms and curvature (2.3); ballDist as Riemannian distance, completeness, holomorphic isometries = G (2.4); n = 1 comparison (2.2)","state":"partial"},{"id":"Layer 3","remaining":"totally geodesic complex submanifolds through a point and their classification (3.2, 3.3)","state":"partial"},{"id":"Layer 4","remaining":"horoball displacement estimates (4.2), parabolic vs loxodromic in discrete groups (4.3), Margulis lemma (4.4), discrete groups fixing a boundary point (4.5)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"cusp structure theorem (6.1), finite presentation (6.2), neat lattices in PU(1,n) (6.4)","state":"partial"},{"id":"Layer 7","remaining":"the analytic space of the quotient, torsion-free quotients as Kähler manifolds, finite quotients, n = 1; only freeness of torsion-free actions is proved","state":"partial"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"4dba4a38567497b874019c28840a0a2fa998c7003e912d12b83c01e0012a8c6c","roadmap":"BallQuotientsAndComplexHyperbolicLattices","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: BallQuotientsAndComplexHyperbolicLattices

This file documents the status of the BallQuotientsAndComplexHyperbolicLattices roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5, lattices in PU(1, n) and the volume of their quotients, is done. Layers 1–4 are partial but largely in place: the group and its boundary, the Kähler form and its volume, sub-balls, and the classification of isometries. Of Layer 6 only Selberg's lemma is proved, Layer 7 has a single ingredient, and Layers 8–12 have not begun.

### Named results

- **PU(1, n) is the biholomorphism group of the ball**: a map restricts to a biholomorphism of the ball exactly when it agrees there with the fractional linear map of an element of U(1, n), and that element is unique in PU(1, n) ([`biholomorphic_ball_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Biholomorphism.html#TauCeti.Matrix.indefiniteUnitaryGroup.biholomorphic_ball_iff)).
- **The classification of isometries**: every nontrivial element is exactly one of elliptic, parabolic or loxodromic ([`isElliptic_or_isParabolic_or_isLoxodromic`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Classification/Basic.html#TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup.isElliptic_or_isParabolic_or_isLoxodromic)). The loxodromic elements are exactly those of positive translation length.
- **Lattices are the discrete groups whose quotients have finite volume**: for the Haar measure normalised by the invariant volume, the covolume is the volume of the quotient of the ball ([`isLattice_iff_discreteTopology_and_covolume_ball_lt_top`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/Covolume.html#TauCeti.Matrix.ProjectiveIndefiniteUnitaryGroup.isLattice_iff_discreteTopology_and_covolume_ball_lt_top)). A lattice is uniform exactly when that quotient is compact.
- **Selberg's lemma in eigenvalue form**: over any field, a finitely generated linear group has a normal subgroup of finite index in which the eigenvalues of each element generate a group with no nontrivial root of unity ([`selberg_lemma`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Neat/Selberg.html#TauCeti.selberg_lemma)). In characteristic zero that subgroup is torsion-free.
- **Stabilisers of sub-balls**: the stabiliser of a sub-ball of dimension m maps continuously onto PU(1, m), with compact kernel the pointwise stabiliser ([`exists_continuous_surjective_isCompact_ker`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/SubBall/Restriction.html#TauCeti.IsSubBall.exists_continuous_surjective_isCompact_ker)).

### Notable definitions and infrastructure

- **The ball as a Kähler manifold** ([`kahlerForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Ball/KahlerForm.html#TauCeti.ComplexUnitBall.kahlerForm)): ω = −i∂∂̄ log(1 − ‖x‖²) is a closed, invariant Kähler form. Its volume is [2ⁿ(1 − ‖x‖²)^−(n+1) times Lebesgue measure](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Ball/Volume.html#TauCeti.ComplexUnitBall.riemannianVolume_eq_withDensity), and the covolume theorems are stated in it.
- **The ball as a metric space** ([`HyperbolicBall`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/HyperbolicBall.html#TauCeti.HyperbolicBall)): `ballDist` makes the ball a metric space with the Euclidean topology and an isometric PU(1, n)-action. Translation lengths and axes are measured here.
- **Sub-balls** ([`IsSubBall`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/IndefiniteUnitaryGroup/SubBall/Basic.html#TauCeti.IsSubBall)): the nonempty affine sections of the ball, equivalently subspaces of signature (1, m). The fixed set of an element with an interior fixed point is a proper sub-ball, which gives the null, nowhere dense non-free locus behind fundamental domains.

### Roadmap coverage

- **Layer 5 is done.** It has lattices in PU(1, n) with left and right covolumes, proper discontinuity exactly for discrete subgroups, and covolume equal to the volume of the quotient.
- **Layer 1 is done except for two comparisons with the supplier**: Ad against the adjoint representation on 𝔰𝔩ₙ₊₁ (§1.2), and P = N ⋊ (M × A) against the minimal parabolic datum (§1.5). G/K ≅ B and the Cartan decomposition are now proved.
- **Layer 2 is partial.**
  - §§2.1, 2.2 and 2.5 are done, except the n = 1 comparison with the hyperbolic metric, which I could not find.
  - From §2.3 only −i∂∂̄ log det h = −(n + 1)ω is proved. Uniqueness and curvature are missing.
  - §2.4 lacks `ballDist` as the Riemannian distance, completeness, and holomorphic isometries = G.
- **Layer 3 is partial.** §§3.1 and 3.4 are done, and the totally geodesic statements (§§3.2–3.3) have not started.
- **Layer 4 is partial.**
  - §4.1 is done.
  - §4.2 has displacement bounds but not the horoball estimate.
  - §§4.3–4.5, with the Margulis lemma, have not started.
- **Layer 6 is partial.** §6.3 is done; §§6.1, 6.2 and 6.4 (cusps, finite presentation, neat lattices) have not started.
- **Layer 7 is partial**: only the freeness of torsion-free discrete actions is proved.
- **Layers 8–12 are untouched.**

## The frontier

- **Horoball displacement estimates (§4.2)**: show that, for a parabolic element fixing ∞, the points it moves by less than ε lie in a horoball, and that a vertical translation displaces by √2 arcsinh(|t|/(2ρ)).
- **Parabolic against loxodromic (§4.3)**: in a discrete group these share no fixed point, so cusp stabilisers lie in M·N. §4.1 supplies the definitions.
- **The Margulis lemma (§4.4)**: the Zassenhaus neighbourhood and the covering argument. A Zassenhaus commutator bound and the properness of the orbit map are already in the tree.
- **Riemannian distance and curvature (§§2.3–2.4)**: identify `ballDist` with the distance of the complex hyperbolic metric, prove completeness, and compute holomorphic sectional curvature −2.
- **Totally geodesic subvarieties (§§3.2–3.3)**: prove uniqueness of the sub-ball with given point and tangent space, then the classification. This needs RiemannianGeometry's second fundamental form.
