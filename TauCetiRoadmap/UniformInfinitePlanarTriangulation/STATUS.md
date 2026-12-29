<!--tauceti-status:v1 {"roadmap":"UniformInfinitePlanarTriangulation","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"ball_ball and planar balls (1.2); LocalMap, Polishness and convergence criteria (1.3); realization and one-endedness (1.4)","state":"partial"},{"id":"Layer 2","remaining":"triangulationCount/diskSet tied to Krikun's number; generating function of Z and boltzmannDisk (2.2); the root surgery (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the step law ν, harmonicity of h, the perimeter kernel and its chain","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"af2f2e5917284174aca2122bca59f62b75b64046d8a2112b2d94f5d46f4a9532","roadmap":"UniformInfinitePlanarTriangulation","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: UniformInfinitePlanarTriangulation

This file documents the status of the UniformInfinitePlanarTriangulation roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers are partial. The foundations of the local topology are in place: locally finite maps, submaps and unique finite balls. The analytic half of the critical law is mostly in place: asymptotics, the count-ratio limit and the closed forms of the partition function, all for Krikun's closed-form numbers. The first piece of the perimeter kernel is in place too. None of this is yet a statement about actual triangulations. The local space, gluing and peeling (Layer 3) and the infinite triangulations and the UIPT (Layer 5) have not begun.

### Named results

- **The asymptotic count of triangulations of a polygon**: the right-hand side of Krikun's formula grows like `C(p) (12√3)ⁿ n^(-5/2)` ([`TauCeti.isEquivalent_krikunNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/KrikunFormula/Basic.html#TauCeti.isEquivalent_krikunNumber)). Its consequence, [the count-ratio limit](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/KrikunFormula/Basic.html#TauCeti.tendsto_krikunNumber_ratio), is what drives the Markov property of Layer 5.
- **The critical partition function**: at the weight `1/(12√3)`, Krikun's numbers sum to `(2 − √3)/4` for the `1`-gon ([`TauCeti.hasSum_krikunNumber_succ_one_mul_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/KrikunFormula/CriticalSum.html#TauCeti.hasSum_krikunNumber_succ_one_mul_pow)) and to `6^p (2p − 5)!!/(8√3 p!)` for `p ≥ 2` ([`TauCeti.hasSum_krikunNumber_mul_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/KrikunFormula/CriticalSum.html#TauCeti.hasSum_krikunNumber_mul_pow)).
- **Existence and uniqueness of balls**: a locally finite map has exactly one ball, a finite rooted map, at each root and radius ([`TauCeti.LocallyFiniteMap.existsUnique_isBall`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/LocalTopology/Ball.html#TauCeti.LocallyFiniteMap.existsUnique_isBall)).
- **Budzinski's constants through the harmonic function**: `C_p = √3 · 12^p · h(p)` with `h(p) = 2p · 4^(−p) · C(2p, p)` ([`TauCeti.markovConstant_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Peeling/HarmonicFunction.html#TauCeti.markovConstant_eq)).
- **Bridges of a planar map**: an edge is a bridge iff its two darts lie on one face ([`TauCeti.CombinatorialMap.IsPlanar.isBridge_edgeOf_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Connectivity.html#TauCeti.CombinatorialMap.IsPlanar.isBridge_edgeOf_iff)). It is the planned route to planar balls.

### Notable definitions and infrastructure

- **Locally finite maps and submaps**: [`TauCeti.LocallyFiniteMap`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/LocallyFinite.html#TauCeti.LocallyFiniteMap) allows maps on arbitrary dart types. [`IsSubmapOn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/LocallyFinite.html#TauCeti.CombinatorialMap.IsSubmapOn) presents the map carried by an `α`-closed set of darts under the first return of the rotation, and such a map is unique up to isomorphism. The infinite maps of Layers 1, 3 and 5 are built on these.
- **Finite rooted maps**: [`TauCeti.RootedMap`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/Rooted/Finite.html#TauCeti.RootedMap) is the vertex map or a rooted class of connected maps. It is countable, with the discrete topology and every set measurable, which makes it the coordinate space of the local topology.
- **Boundary distance and simple faces**: [`boundaryDist`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/BoundaryDistance.html#TauCeti.CombinatorialMap.boundaryDist) uses integer iterates of the face permutation, so it works on infinite faces. [`IsSimpleFace`](https://taucetiproject.org/docs/TauCeti/Combinatorics/CombinatorialMap/SimpleBoundary.html#TauCeti.CombinatorialMap.IsSimpleFace) is shown to give the boundary part of a simple-boundary triangulation. Both feed the metric peeling rule and gluing.

### Roadmap coverage

**Layer 1 is partial.** Section 1.1 is essentially done: locally finite maps, distances, boundary distance, simple faces, submaps, finite ball darts and the comparison with finite maps. In 1.2, rooted classes, `RootedMap`, rooted submaps, `IsBall`, `RootedMap.ball` and `existsUnique_isBall` are proved. The tree index has no `ball_ball`, no planarity of balls and no `RootedMap.IsPlanar`. Nothing of 1.3 (`LocalMap`, Polishness, convergence criteria) or 1.4 (realization, one-endedness) is there.

**Layer 2 is partial.** The 2.1 asymptotics and the 2.2 closed forms for `Z(p)` are proved for Krikun's numbers, and Krikun's recursion has a solution identified with them. Still absent: `triangulationCount`, `diskSet`, a count of actual rooted triangulations, the generating function `Σ Z(p + 1) xᵖ` with its two sums, `boltzmannDisk`, and all of 2.3.

**Layer 4 is partial.** Only the first item of 4.2 is in place, the harmonic function and `markovConstant_eq`.

**Layers 3 and 5 are untouched.** The tree index has no gluing, explored maps or peeling step, and no exploration law.

## The frontier

- **The step law and harmonicity (4.1–4.2)**: define `ν`, prove it is a centred probability law, and prove `Σ_q ν(q − p) h(q) = h(p)`. What is missing is 2.2's generating function `Σ Z(p + 1) xᵖ` and its sums at `x = 1/12`. Like the closed forms already proved, these can be taken over Krikun's numbers.
- **Balls of balls and planar balls (1.2)**: `[[m]_R]_r = [m]_r` for `r ≤ R`, `[m]_r = m` for large `r`, and planarity of balls via the bridge criterion now in the tree.
- **The local space (1.3)**: `LocalMap` as coherent ball sequences, Polishness, and the convergence and measure-extension criteria. These follow the pattern of the locally finite trees and need the ball-of-a-ball identity.
- **Connecting Krikun's number to triangulations (2.1)**: `triangulationCount`, `diskSet` and `triangulationCount_eq`. Rooted classes and `IsSimpleBoundaryTriangulation` are now in the tree, but the index holds no proof that triangulations satisfy Krikun's recursion or formula, so the count of maps is still the blocker. Once it lands, the proved asymptotics and sums transfer almost verbatim.
- **Peeling and the UIPT (Layers 3 and 5)**: everything remains, waiting on the local space, the map count and the perimeter kernel.
