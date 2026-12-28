<!--tauceti-status:v1 {"roadmap":"SmoothRepresentationsOfLocalGroupsPartII","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f","ts":"2026-12-21T12:28:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer SRU.0","remaining":"unitary dual, smooth vectors and K-type projectors, GNS domination, strong continuity of infinite Hilbert sums, elementary positive-type bounds","state":"partial"},{"id":"Layer SRU.1","remaining":"coefficient weak containment, integrated form, weak-* compactness, Raikov, Fell topology on the dual, corrected Gan–Savin closure and isolated summands","state":"partial"},{"id":"Layer SRU.2","state":"untouched"},{"id":"Layer SRU.3","state":"untouched"},{"id":"Layer SRU.4","state":"untouched"},{"id":"Layer SRU.5","state":"untouched"},{"id":"Layer SRU.6","state":"untouched"},{"id":"Layer SRU.7","state":"untouched"}],"readme_sha":"3a8e321b9c6871934966bab359273bf6bd9d655905a05c5c864bfcdf0b2d171e","roadmap":"SmoothRepresentationsOfLocalGroupsPartII","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f"}-->
# Status: SmoothRepresentationsOfLocalGroupsPartII

This file documents the status of the SmoothRepresentationsOfLocalGroupsPartII roadmap up until `59c6e45` (2026-12-21T12:28:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** SRU.0 now has its main theorem and most of its core. The GNS construction exists with both existence and uniqueness, and a function of positive type is pure exactly when its GNS representation is irreducible. SRU.0 is still partial: the unitary dual, smooth vectors, the domination statement and parts of the elementary positive-type API are missing. SRU.1 has only Milman's converse to Krein–Milman. SRU.2–SRU.7 have not begun.

### Named results

- **Pure functions of positive type are irreducible** — a continuous φ of positive type with φ(e) = 1 is an extreme point of P₁(G) exactly when its GNS representation is topologically irreducible, on any topological group. Two further theorems complete SRU.0.7: coefficients of unit vectors in irreducible representations are extreme, and the extreme points of P≤1(G) are 0 and those of P₁(G). ([`mem_extremePoints_positiveTypeOne_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/PurePositiveDefinite.html#Matrix.PosSemidef.mem_extremePoints_positiveTypeOne_iff))
- **The GNS characterization of continuous positive-definite functions** — on a group with separately continuous multiplication, φ is continuous and of positive type exactly when it is a diagonal coefficient of a strongly continuous unitary representation. ([`continuous_and_posSemidef_inv_mul_iff_exists_isUnitary`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/PositiveDefinite.html#TauCeti.continuous_and_posSemidef_inv_mul_iff_exists_isUnitary))
- **Uniqueness of the GNS triple** — if ξ is a cyclic vector of a unitary representation π with coefficient φ, the GNS representation of φ is unitarily equivalent to π. The equivalence sends the GNS vectors to the orbit of ξ, and it is the unique isometry that does so. ([`gnsEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/PositiveDefinite.html#Matrix.PosSemidef.gnsEquiv))
- **Schur's lemma for topologically irreducible unitary representations** — a bounded operator commuting with every operator of such a representation on a Hilbert space is a scalar. ([`exists_eq_smul_one`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/Schur/Basic.html#ContRepresentation.IsTopologicallyIrreducible.exists_eq_smul_one))
- **Milman's converse to the Krein–Milman theorem** — in a Hausdorff locally convex real space, if the closed convex hull of F is compact, every extreme point of it lies in the closure of F (SRU.1.2). ([`extremePoints_closure_convexHull_subset_closure`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/KreinMilman.html#TauCeti.extremePoints_closure_convexHull_subset_closure))

### Notable definitions and infrastructure

- **The convex sets P₁(G) and P≤1(G)** ([`positiveTypeOne`](https://taucetiproject.org/docs/TauCeti/GroupTheory/PositiveDefinite/PositiveType.html#TauCeti.positiveTypeOne)) are the continuous positive-type functions with φ(e) = 1, and with Re φ(e) ≤ 1. Ĝ and weak-* compactness will be built on them.
- **Topological irreducibility** ([`IsTopologicallyIrreducible`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Irreducible.html#ContRepresentation.IsTopologicallyIrreducible)) has a dense-span criterion and agrees with algebraic irreducibility in finite dimension. By that criterion every nonzero vector is cyclic, which is what makes the class of a representation in Ĝ independent of the chosen vector.
- **Hilbert direct sums** ([`hilbertSum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/HilbertSum.html#ContRepresentation.hilbertSum)) act coordinatewise on ℓ² and are unitary. Continuity is proved only over a finite index type, and there it is norm continuity.

### Roadmap coverage

SRU.0 is partial. 0.7 is done. 0.5 is done apart from the domination statement (BHV Proposition C.5.1), which the index does not hold and which the proof of 0.7 no longer needs. 0.1 has unitarity, topological irreducibility, cyclicity and the finite-dimensional comparison, but the index holds no named strong-continuity predicate or unitary-equivalence relation. 0.2 lacks strong continuity of Hilbert sums over infinite families. In 0.3, P₁ and P≤1, convexity, sums, multiples, limits and φ(e) ≥ 0 are in place. The bounds |φ(g)| ≤ φ(e), the identity φ(g⁻¹) = conj φ(g), closure under products and the uniform-continuity estimate were not found. 0.4 has positivity, normalisation and orthogonal additivity of coefficients. The unitary dual (0.6) and smooth vectors with K-type projectors (0.8) were not found. SRU.1 is partial: only Milman's converse (1.2) is present. The library's existing weak containment (of covariant pairs, via C⋆-kernels) and Fell topology (on closed sets) are not the notions SRU.1 asks for. Layers SRU.2–SRU.7 are untouched.

## The frontier

- **The unitary dual (SRU.0.6)** — every input named in the roadmap is now present: GNS uniqueness, the dense-span criterion and pure-iff-irreducible. What remains is the quotient of the irreducible part of P₁(G), the class [π] with its independence of the vector, and [π] = [ρ] ⇔ π ≃ᵤ ρ.
- **Elementary positive-type and coefficient API (SRU.0.3–0.4)** — the bounds |φ(g)| ≤ φ(e) and φ(g⁻¹) = conj φ(g), closure under products, and the uniform estimate ‖c(π,v) − c(π,w)‖ ≤ (‖v‖ + ‖w‖)‖v − w‖. That estimate drives transitivity of weak containment.
- **Strongly continuous Hilbert sums and weak containment (SRU.0.2, SRU.1.1)** — prove strong continuity of the sum over an arbitrary index by density of finitely supported vectors. Then define coefficient weak containment with its family form, transitivity and BHV Lemma F.1.3.
- **GNS domination (BHV Proposition C.5.1)** — still in the 0.5 API and the route to Lemma F.1.3. It needs the polar decomposition from OperatorTheory/PolarDecomposition Part B.
- **Smooth vectors of unitary representations (SRU.0.8) and the spherical calculations (SRU.5)** — neither has begun. SRU.5 may start without waiting for SRU.1–SRU.4.
