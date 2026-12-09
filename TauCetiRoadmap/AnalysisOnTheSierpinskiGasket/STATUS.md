<!--tauceti-status:v1 {"roadmap":"AnalysisOnTheSierpinskiGasket","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"sierpinskiIFS, words, vertices and edges with the cell lemma (1.1); density of the vertices (1.2); level networks and connectivity (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"776c562b38cd97d02f1665c5a6eca92fba411c2ee46e53379a4dd9ab2fa18a66","roadmap":"AnalysisOnTheSierpinskiGasket","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: AnalysisOnTheSierpinskiGasket

This file documents the status of the AnalysisOnTheSierpinskiGasket roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 1 exists: the plane, the three corners of the triangle and the three half-scale maps of the Sierpiński system, with their basic metric facts. The rest of Layer 1 (the system itself, words, vertices, edges, density, level networks) and all of Layers 2 to 5 have not begun, so none of the roadmap's headline theorems is in reach yet.

### Notable definitions and infrastructure

- **The cell maps** — [`cellMap`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Basic.html#TauCeti.SierpinskiGasket.cellMap) is the similarity `Fᵢ x = midpoint(pᵢ, x)` of ratio `1/2` centred at the corner `pᵢ`; it is [Lipschitz with constant 1/2](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Basic.html#TauCeti.SierpinskiGasket.lipschitzWith_cellMap), which is exactly the field the Sierpiński iterated function system of 1.1 needs, and it [fixes its corner](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Basic.html#TauCeti.SierpinskiGasket.isFixedPt_cellMap), the first step of the density argument of 1.2.
- **The corners and the junction identity** — the [corners](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Basic.html#TauCeti.SierpinskiGasket.corner) `(0, 0)`, `(1, 0)`, `(1/2, √3/2)` in the [plane](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Basic.html#TauCeti.SierpinskiGasket.Plane) `EuclideanSpace ℝ (Fin 2)`, together with [`Fᵢ pⱼ = Fⱼ pᵢ`](https://taucetiproject.org/docs/TauCeti/Analysis/SierpinskiGasket/Basic.html#TauCeti.SierpinskiGasket.cellMap_corner_comm): two first-level cells meet at the midpoint of a side, which is what makes vertices of the level graphs shared rather than duplicated.

### Roadmap coverage

Layer 1 is partial: of target 1.1 only `Plane`, `corner` and `cellMap` with their lemmas have landed; the copied `IFS` structure, `sierpinskiIFS`, `wordMap`, `vertices`, `edges`, `vertexSet` and the barycentric cell lemma are missing, and 1.2 (density) and 1.3 (level networks and their connectivity) are untouched. Layers 2 (energies and the `(2/5, 2/5, 1/5)` rule), 3 (harmonic functions), 4 (resistance metric) and 5 (Laplacian, Gauss–Green, Dirichlet problem) are untouched.

## The frontier

- **The Sierpiński system and the level graphs (1.1)** — copy `IFS` and `IFS.IsAttractor` from FractalGeometry 1.1, build `sierpinskiIFS` from the existing cell maps, define `wordMap`, `vertices m`, `edges m` and `vertexSet`, and prove the barycentric description of cells with its consequences (two cells of level `m` meet in at most a common corner; `|V_m| = (3^(m+1) + 3)/2`, `|edges m| = 3^(m+1)`).
- **Density of the vertices (1.2)** — `closure_vertexSet`: an attractor of the system is the closure of `V_*`; the corner fixed points and the halving of distances are already available.
- **The level networks (1.3)** — copy the network definitions from ElectricalNetworksAndRandomWalks, define `levelNetwork m` with conductance `(5/3)^m`, and prove its graph connected by induction on `m`.
- **Level energies and harmonic extension (2.1–2.3)** — the first theorem-level target: the finite-level self-similar identity, renormalisation by `5/3`, and the `(2/5, 2/5, 1/5)` rule; needs all of Layer 1.
