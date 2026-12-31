<!--tauceti-status:v1 {"roadmap":"PolyhedralAndCubicalComplexesDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"model spaces M_κⁿ; κ ≠ 0 waits on the angle-metric sphere and hyperboloid distance from sibling roadmaps","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"cube complexes (4.1) and grid complexes I(m, j); only the rounding arithmetic for nearest-vertex maps has landed","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"immersions and coverings of Serre graphs (6.1) can start on existing graph API","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"right-angled Artin groups (9.1) can start; Salvetti complexes need Layer 4","state":"untouched"}],"readme_sha":"1c36ff66bf73360b037c803f0506df04266e8456657a199fdb2c9ccd2c4c54e3","roadmap":"PolyhedralAndCubicalComplexesDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: PolyhedralAndCubicalComplexesDictionary

This file documents the status of the PolyhedralAndCubicalComplexesDictionary roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The dictionary has not really begun. None of its nine layers has a milestone in the tree. The only contribution so far is the integer rounding arithmetic that the nearest-vertex maps of the grid complexes (README 4.2) will rest on. No model space, polyhedral complex, cube complex, link, hyperplane or Salvetti complex has been defined.

### Notable definitions and infrastructure

- **Rounding on odd subdivisions.** When each coarse interval is cut into an odd number of steps, the rounded point is strictly closer than every other grid vertex ([`Int.abs_sub_round_div_lt`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Round.html#Int.abs_sub_round_div_lt)). Rounding through an intermediate grid also agrees with rounding directly ([`TauCeti.round_round_div_of_odd`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Round.html#TauCeti.round_round_div_of_odd)). With 3^(i−j) as the odd factor, these give the README's argument that the nearest vertex of I(m, k + j) is unique and obtained by rounding coordinates, and they explain why the nearest-vertex maps compose as the 4.2 checks require. They are statements about integers and do not yet mention any complex.

### Roadmap coverage

All nine layers are untouched as layers:

- **Layers 1–3:** model spaces and convex cells, polyhedral complexes, and complexes of simplices with subdivision and the CW structure.
- **Layer 4:** cube complexes and the grid complexes. The rounding lemmas above are supporting arithmetic for 4.2, not one of its API items.
- **Layer 5:** links.
- **Layer 6:** combinatorial maps and immersions.
- **Layer 7:** nonpositive curvature, CAT(0) cube complexes, the ℓ¹ and ℓ² metrics, and property FW.
- **Layer 8:** hyperplanes.
- **Layer 9:** right-angled Artin groups, Salvetti complexes and specialness.

I searched the tree for each layer's central objects: cube complexes in the README's sense, polyhedral complexes glued by isometries, string pseudometrics, clique and flag complexes, immersions of Serre graphs, combinatorial maps of polygonal complexes, nonpositive curvature, property FW, midcubes, right-angled Artin groups and Salvetti complexes. The matches that came back are unrelated namesakes, such as the cubical totalisation in homological algebra and immersions of schemes.

## The frontier

- **Cube complexes (4.1).** Defining unit cubes glued by an equivalence relation satisfying conditions (a) and (b), as drafted in the roadmap's suggested signatures, with the space, vertices and 1-skeleton graph. Nearly every later layer depends on this. It needs only Mathlib's Euclidean spaces and Tau Ceti's [`TauCeti.SerreGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Serre/Basic.html#TauCeti.SerreGraph).
- **Grid complexes and nearest-vertex maps (4.2).** The arithmetic is in place. What remains is I(m, j) as a cube complex, its cell counts and refinements, and the maps n(i, j) built from the rounding lemmas. This waits on 4.1.
- **Immersions and coverings of Serre graphs (6.1).** This section stands apart from the cube-complex work and is ready to start. It needs graph morphisms, their prefunctors and the reduced-path lemmas, all of which the tree already holds. I found no immersion or covering predicate on Serre graphs.
- **Right-angled Artin groups (9.1).** The group is a presented group with one commutator relator per edge, and it is to be compared with [`TauCeti.ArtinGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Artin.html#TauCeti.ArtinGroup). This is also independent of the complexes. The Salvetti complex of 9.2 has to wait for 4.1 and the 2-cell attachment theorem of AlgebraicTopology §1.7.
- **Model spaces for κ ≠ 0 (1.1).** This is blocked on suppliers. I found no angle-metric sphere (`AngleSphere`) in the tree. The `TauCeti.hyperbolicDist` that exists is the Poincaré distance on the complex disc, not the hyperboloid distance in ℝⁿ⁺¹. The κ = 0 case could start now, but the length-structure and subdivision headlines are stated for every κ.
