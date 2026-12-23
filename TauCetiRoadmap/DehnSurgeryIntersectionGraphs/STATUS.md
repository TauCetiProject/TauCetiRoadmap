<!--tauceti-status:v1 {"roadmap":"DehnSurgeryIntersectionGraphs","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"distance-one/basis and integrality in §1.1, geometric intersection, homology of fillings; standard position, graph pairs, Glass's index lemma","state":"partial"},{"id":"Layer 2","remaining":"Parry's theorem (all types implies torsion); all of §2.2, faces representing types and the directed graphs Γ(τ)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"Gordon–Luecke, reducible surgeries and the proof of Property P; the proposition is pinned but unproved","state":"untouched"}],"readme_sha":"11cc6ac23843aa6f65c7776b5d303b3a635ea488ae7a3a25e3b14b188d70f5f3","roadmap":"DehnSurgeryIntersectionGraphs","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: DehnSurgeryIntersectionGraphs

This file documents the status of the DehnSurgeryIntersectionGraphs roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has made a start at two points near its base: the algebraic distance of slopes from §1.1, and the representation of sign types with Gordon–Luecke's basis lemma from §2.1. Nothing has landed yet on intersection graphs, Scharlemann cycles, the combinatorial dichotomies, the topology of faces, thin position, or the theorems on knots in `S³`. Property P is still a pinned proposition, not a theorem.

### Named results

- **The basis lemma** (Gordon–Luecke, *Reducible manifolds and Dehn surgery*, Lemma 4.4) — a set of integer vectors representing all types either contains as many vectors linearly independent over ℚ as there are coordinates, or has a subset that still represents all types and on which one coordinate vanishes: [`Set.RepresentsAllTypes.linearIndependent_or_exists_coord_eq_zero`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/IntersectionGraph/SignType.html#Set.RepresentsAllTypes.linearIndependent_or_exists_coord_eq_zero).
- **Minimal representing sets span** (Gordon, *Combinatorial methods*, Lemma 3.2) — a minimal set representing all types contains a linearly independent family indexed by the coordinates it uses: [`Minimal.exists_linearIndependent_of_representsAllTypes`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/IntersectionGraph/SignType.html#Minimal.exists_linearIndependent_of_representsAllTypes).
- **Distance zero means equal slopes** — on a free `ℤ`-module of rank two, two slopes are at distance zero exactly when they coincide: [`TauCeti.Slope.distance_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Distance.html#TauCeti.Slope.distance_eq_zero_iff).

### Notable definitions and infrastructure

- **The distance of slopes**, [`TauCeti.Slope.distance`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Distance.html#TauCeti.Slope.distance), is defined as the absolute intersection number of primitive representatives. It is symmetric and invariant under linear equivalences ([`LinearEquiv.slope_distance_congr`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/Distance.html#LinearEquiv.slope_distance_congr)), which gives the invariant `Δ(α, β)` that every later count is phrased in.
- **Representing a type and representing all types**, [`TauCeti.RepresentsType`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/IntersectionGraph/SignType.html#TauCeti.RepresentsType) and [`Set.RepresentsAllTypes`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/IntersectionGraph/SignType.html#Set.RepresentsAllTypes), take types over an arbitrary index type and come with invariance under negation and under dropping unused coordinates. These are the notions that §2.2's faces of `G_P` will be measured against, and the input to Parry's theorem.

### Roadmap coverage

Layer 1 is partial. In §1.1 the distance is defined, symmetric, zero exactly on the diagonal and invariant under automorphisms. Still to come in §1.1 are distance one characterising bases, `Δ` as the minimal geometric intersection number, and the homology of fillings. §§1.2–1.4 (standard position, labelled fat-vertex graphs and graph pairs with their realisation theorem, and Glass's index lemma) have nothing in the index. Layer 2 is partial. In §2.1, representation, its basic invariances and the basis lemma with its minimal-set corollary are done, but Parry's theorem is not. §2.2, faces representing types and the directed graphs `Γ(τ)`, has not begun. Layers 3, 4 and 5 are untouched. Layer 6 is untouched as a set of proofs: [`TauCeti.KronheimerMrowkaPropertyPTheorem`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/NontrivialKnot.html#TauCeti.KronheimerMrowkaPropertyPTheorem) exists only as a proposition, with consequences derived from it as a hypothesis, and neither the Gordon–Luecke theorem nor the results on reducible surgeries are in the index.

## The frontier

- **Parry's theorem** — a set representing all types has a subset whose span leaves nonzero torsion in the quotient of `ℤⁿ`. It completes §2.1 and needs only the definitions now in place, plus the orthant reformulation the README describes.
- **Glass's index lemma (§1.4)** — the switch-counting identity `Σ I(v) + Σ I(f) = χ(S)` for directed graphs in a surface. It is purely combinatorial and is the tool that §2.2's sink-and-source arguments run on. It needs a combinatorial map carrier, which `TauCeti.BipartiteRibbonGraph` partly supplies.
- **Labelled fat-vertex graphs and graph pairs (§1.3)** — isolated vertices, placements of components, labels, signs and the parity rule on top of the ribbon-graph carrier, with the Euler-characteristic bookkeeping. Layers 2.2 through 4 are all stated in these terms.
- **The rest of §1.1** — distance one exactly when representatives form a basis, and the denominator and integrality facts for slopes measured from the meridian. These are short and algebraic. The geometric-intersection statement depends on GeometricTopology §1.7.2.
- **Faces representing types (§2.2)** — the directed graph `Γ(τ)`, switch labels and the derivative of a type, through Gordon's Proposition 5.5. This waits on §1.3 and §1.4.
