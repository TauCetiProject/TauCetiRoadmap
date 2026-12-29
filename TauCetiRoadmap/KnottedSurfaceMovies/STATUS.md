<!--tauceti-status:v1 {"roadmap":"KnottedSurfaceMovies","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"tangles rel boundary in M, paths and isotopy extension; the cornered product M × [0,1], tangle cobordisms, their category, traces, gluing","state":"untouched"},{"id":"Layer 2","remaining":"geometric events and event cobordisms, realization of Morse movies, presentation, χ(Σ) − |E|/2 count and completeness; only event words and their Euler count exist","state":"partial"},{"id":"Layer 3","remaining":"diagrams on F rel E with lifts and PD-codes with ports; the relative Reidemeister theorem in F × I","state":"untouched"},{"id":"Layer 4","remaining":"diagram movies and movie relations on F, the relative movie theorem, Roseman form, gluing/canopolis, specializations","state":"untouched"}],"readme_sha":"2150e593073023d8dd8d8ce3c43a30baae39912731ddc8961f8436a140d62b3a","roadmap":"KnottedSurfaceMovies","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: KnottedSurfaceMovies

This file documents the status of the KnottedSurfaceMovies roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only one layer has begun. Layer 2 has the combinatorial side of §2.2: Morse events as letters and their Euler count. No tangles in 3-manifolds or tangle cobordisms exist yet (Layer 1), so none of the geometric theorems can be stated. Diagrams on surfaces (Layer 3) and the relative movie theorem (Layer 4) have not begun.

### Named results

- **Invariance of the Morse Euler count under the movie relations** — the count #births − #saddles + #deaths of a word of events is [additive under concatenation](https://taucetiproject.org/docs/TauCeti/KnotTheory/Movie/MorseEvent.html#TauCeti.KnotTheory.morseEulerCount_append), [unchanged when events are reordered](https://taucetiproject.org/docs/TauCeti/KnotTheory/Movie/MorseEvent.html#List.Perm.morseEulerCount_eq), and [unchanged when a pair of events of adjacent index is deleted](https://taucetiproject.org/docs/TauCeti/KnotTheory/Movie/MorseEvent.html#TauCeti.KnotTheory.morseEulerCount_append_cons_cons). These are the combinatorial shadows of concatenation, distant interchange and cancellation in §2.4. It is not yet related to χ(Σ) − |E|/2.

### Notable definitions and infrastructure

- **Morse events** — [`TauCeti.MorseEvent`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Movie/MorseEvent.html#TauCeti.MorseEvent) has the three cases birth, saddle and death, with [their Morse index](https://taucetiproject.org/docs/TauCeti/KnotTheory/Movie/MorseEvent.html#TauCeti.MorseEvent.index) 0, 1 or 2. It is the alphabet of event words that §2.2 names. For now it carries no supports, bands or discs.
- **The Morse Euler count** — [`morseEulerCount`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Movie/MorseEvent.html#TauCeti.KnotTheory.morseEulerCount) is the sum of (−1)^index over a word of events. It is the number that the Euler-count theorem of §2.3 will identify with χ(Σ) − |E|/2.

### Roadmap coverage

Layer 2 is partial. Of §2.2, only the event alphabet and the Euler count on event words exist. The geometric Morse events with their event cobordisms (§2.1), the realization of a Morse movie as a tangle cobordism (§2.2), and the presentation, Euler-count and completeness theorems (§§2.3–2.4) are absent. Layers 1, 3 and 4 are untouched. Searches of the tree for tangles rel boundary, tangle cobordisms, traces of paths, diagrams on surfaces, movie moves, Roseman moves and canopolis structures found nothing. The planar PD-code Reidemeister moves in the tree are supplier material, not the relative Reidemeister theorem on F.

## The frontier

- **Tangles rel boundary and their paths (§1.1)** — the carrier for everything else: tangles in a compact 3-manifold M ending on E with a fixed collar germ, paths of tangles, and isotopy extension rel ∂M from the Diffeotopy suppliers. Nothing for it exists in the tree yet.
- **The cornered product and the cobordism category (§1.2)** — M × [0, 1] as a manifold with corners, tangle cobordisms up to equivalence rel boundary, stacking, traces of paths, and additivity of χ(Σ) − |E|/2. This is needed before any event cobordism can be built.
- **Geometric Morse events (§2.1)** — the existing event alphabet still needs balls, discs and bands relative to a tangle, the standard event cobordisms with one nondegenerate critical point each, and naturality under diffeotopies. This needs §§1.1–1.2.
- **The Euler count theorem (§2.3)** — the Morse Euler count of a movie presenting Σ equals χ(Σ) − |E|/2. The combinatorial invariance lemmas are in place, but the statement needs realization (§2.2) and Morse position from the SurfacesInFourManifolds and CerfTheory suppliers.
- **Diagrams on F rel E (§3.1)** — this can start independently of Layers 1–2 at the level of PD-codes with boundary ports on a surface. Lifts to F × I and the relative Reidemeister theorem (§3.2) still need §1.1 and the KhovanovHomology general-position floor.
