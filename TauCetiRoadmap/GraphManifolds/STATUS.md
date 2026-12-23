<!--tauceti-status:v1 {"roadmap":"GraphManifolds","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"tie the form to H₁ of an oriented boundary torus and homeomorphism degree; §§1.2–1.4: boundary tori, half lives half dies, gluing, Dehn filling as gluing","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"f4a73a22274b853e1fe36634e76c6b38c91bb0f436b50ee44c288ecaebaa4885","roadmap":"GraphManifolds","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: GraphManifolds

This file documents the status of the GraphManifolds roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the algebraic core of §1.1 is in place: intersection numbers on an oriented rank-two lattice, the distance of slopes, and the ℤ-torsor of boundary sections. The rest of Layer 1 (boundary tori of 3-manifolds, gluing along them, Dehn filling as gluing) has not begun. Layers 2–6 (Seifert pieces with boundary, the examples, graph manifolds, plumbing and the classifications) are untouched.

### Named results

- **Unimodularity of the intersection form** — on a free rank-two ℤ-module with an orientation, `a ↦ (a · –)` is a bijection onto the dual ([`Orientation.bijective_intersectionForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Orientation/IntersectionForm.html#Orientation.bijective_intersectionForm)).
- **Distance of slopes as an absolute intersection number** — for every orientation, `Δ([a], [b]) = |a · b|` on primitive representatives ([`Orientation.slope_distance_mk_mk`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Distance.html#Orientation.slope_distance_mk_mk)). It is invariant under linear equivalences, such as those that torus homeomorphisms induce on homology ([`LinearEquiv.slope_distance_congr`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Distance.html#LinearEquiv.slope_distance_congr)).
- **Boundary sections form a ℤ-torsor** — if `s · h = 1`, then `n ↦ [s + n h]` is a bijection from ℤ onto the slopes at distance one from `h` ([`Orientation.sectionSlopeEquiv`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Distance.html#Orientation.sectionSlopeEquiv)). This is Convention 4's bookkeeping for changing a section by `n` fibres.
- **The rank-two Cramer identity** — `(a · b) v = (v · b) a − (v · a) b` ([`Orientation.intersectionForm_smul_eq_sub`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Orientation/IntersectionForm.html#Orientation.intersectionForm_smul_eq_sub)).
### Notable definitions and infrastructure

- **The intersection form of an orientation** ([`Orientation.intersectionForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Orientation/IntersectionForm.html#Orientation.intersectionForm)). It is defined as the determinant pairing of any positive basis, so `a · b = a₀b₁ − a₁b₀` in positive coordinates, it changes sign under orientation reversal, and its Gram matrix is the standard symplectic one. Every later gluing matrix and fibre intersection number will be computed with it.
- **The distance of slopes** ([`TauCeti.Slope.distance`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Distance.html#TauCeti.Slope.distance)). It is symmetric, vanishes exactly on equal slopes, and gives distance one between the meridian and longitude of a framed boundary torus.

### Roadmap coverage

Layer 1 is partial. Within §1.1 the algebra is done: the form is alternating and unimodular, it changes sign under orientation reversal, it is natural under linear equivalences and has a coordinate formula; `Δ(s, s) = 0`, `Δ` is invariant, and the distance-one slopes form a ℤ-torsor. Two things in §1.1 are still missing. The pairing is not yet tied to `H₁(T; ℤ)` of an oriented `TauCeti.BoundaryTorus` through its fundamental class (Convention 3), and the statement that a torus homeomorphism multiplies intersection numbers by its degree `±1` is absent. §§1.2–1.4 are also missing: the tree index has no half-lives-half-dies statement, no rational longitude and no gluing of 3-manifolds along boundary tori. Layers 2 through 6 are untouched. I searched the tree index for the relative Euler number, Seifert pairs, the interior comparison, cable spaces, `GraphManifoldDecomposition`, `NeumannPlumbingGraph` and graph torus decompositions, and none of them appear. The Seifert fibration API that exists is the supplier's, not this roadmap's.

## The frontier

- **Intersection numbers on an oriented boundary torus** — orient `H₁(T; ℤ)` from a homological orientation of `T` via `Λ² H₁ ≅ H₂`, so that the new form becomes Convention 3's pairing. Then prove that a homeomorphism of oriented tori scales it by its degree, and that `μ · λ = +1` for the product orientation of `∂(D² × S¹)`. This needs AlgebraicTopology 5.4 and 6.3.
- **Boundary tori and half lives, half dies (§1.2)** — the boundary of a compact 3-manifold as a finite union of closed surfaces, and the rational Lagrangian kernel of `⊕ H₁(Tⱼ) → H₁(M)` with the resulting rational longitude. This needs Poincaré–Lefschetz duality (AlgebraicTopology 6.4).
- **Gluing along boundary tori (§1.3)** — show that `M ∪_φ N` and `M / φ` are compact 3-manifolds, depend only on the isotopy class of `φ` and are oriented compatibly with both pieces, and prove Mayer–Vietoris for them. This waits on GraphsOfSpaces §6.2's `glueAlong`/`selfGlue`.
- **Fibred structure near the boundary (§2.1)** — boundary tori of a Seifert piece with their fibre slopes, and the interior comparison `isSeifertFibered_interior_iff`. Of all of Layer 2 this needs the least from Layer 1.
- **The relative Euler number (§2.4)** — the roadmap's basic invariant and the gate to Layers 3–5. It needs sections (§2.3) and the filling description, which requires Dehn filling as gluing (§1.4).
