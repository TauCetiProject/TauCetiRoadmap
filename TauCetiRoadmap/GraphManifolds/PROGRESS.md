# Progress log: GraphManifolds

An append-only record of what landed on the GraphManifolds roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"ff1a3d9047d6934ec452bfca32ef94c4d4609aea","prs":[60129],"roadmap":"GraphManifolds","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
## GraphManifolds: 2026-12-15 to 2026-12-15 (`ff1a3d9` to `414a5ac`)

The roadmap's first work lays the algebraic groundwork of Layer 1: intersection numbers and the distance of slopes on a torus (TauCeti#60129). An orientation of a free rank-two ℤ-module now carries an [intersection form](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Orientation/IntersectionForm.html#Orientation.intersectionForm), the determinant pairing of any positive basis. It is alternating and [unimodular](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Orientation/IntersectionForm.html#Orientation.bijective_intersectionForm), changes sign when the orientation is reversed, and is natural under linear equivalences. From it comes the [distance of slopes](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Distance.html#TauCeti.Slope.distance), `Δ = |a · b|` on primitive representatives and independent of the orientation, which is [invariant under linear equivalences](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Distance.html#LinearEquiv.slope_distance_congr) and vanishes exactly on equal slopes. The meridian and longitude of a framed boundary torus are at distance one. The slopes at distance one from a fibre slope `h` are shown to be [a torsor under ℤ](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Distance.html#Orientation.sectionSlopeEquiv) via `n ↦ [s + n h]`, which is the bookkeeping that boundary sections of Seifert pieces need. Supporting lemmas include a rank-two Cramer identity for determinants.

So far all of this is linear algebra on an abstract oriented lattice. Nothing yet links the orientation to a torus's fundamental class or treats homeomorphism degree, and boundary tori of 3-manifolds, gluing along them and Dehn filling as gluing have not started.
