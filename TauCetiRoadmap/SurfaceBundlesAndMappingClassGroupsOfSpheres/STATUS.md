<!--tauceti-status:v1 {"roadmap":"SurfaceBundlesAndMappingClassGroupsOfSpheres","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.1 for G-bundles with prescribed identification, over the square and smoothly; transport and monodromy, circle classification, π₁ exact sequence","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"baf176bd4cacef76095cf1609560c4d96524d630646dcfa8b1a45c9748844eb0","roadmap":"SurfaceBundlesAndMappingClassGroupsOfSpheres","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: SurfaceBundlesAndMappingClassGroupsOfSpheres

This file documents the status of the SurfaceBundlesAndMappingClassGroupsOfSpheres roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first step of the bundle theory exists so far: fibre bundles over the unit interval are trivial, for the full homeomorphism group of the fibre. None of the mapping class group layers (marked discs and spheres, Artin's theorem, punctured spheres, the torus) has begun. Neither have transport, monodromy, or the classification of bundles over the circle, over graphs and over surfaces.

### Named results

- **Triviality of bundles over the interval** — for any fibre `F`, every fibre bundle over `[0, 1]` has total space homeomorphic to `[0, 1] × F` over the base ([`FiberBundle.exists_homeomorph_prod_unitInterval`](https://taucetiproject.org/docs/TauCeti/Topology/FiberBundle/UnitInterval.html#FiberBundle.exists_homeomorph_prod_unitInterval)). This is the special case that §5.1 of the README names. It also holds for a bare locally trivial map with a trivialization around every point ([`TauCeti.exists_homeomorph_prod_unitInterval_of_exists_trivialization`](https://taucetiproject.org/docs/TauCeti/Topology/FiberBundle/UnitInterval.html#TauCeti.exists_homeomorph_prod_unitInterval_of_exists_trivialization)).

### Notable definitions and infrastructure

- **Gluing trivializations along a cut point.** Two trivializations can be combined into one that [agrees with the first below a point `a` of the base](https://taucetiproject.org/docs/TauCeti/Topology/FiberBundle/Trivialization.html#Bundle.Trivialization.piecewiseLe_apply_of_le). This is the row-by-row patching that the README's route for §5.1 uses. It is the natural tool for the square case and the `G`-equivariant case as well.

### Roadmap coverage

Layer 5 is partial. In §5.1 only the case `G = Homeo(F)` over `[0, 1]` is done, with no prescribed identification over `0`. The `G`-bundle statement, the square `[0, 1]²` and the smooth version remain. So do all of §5.2 (transport and the monodromy homomorphism), §5.3 (bundles over the circle) and §5.4 (the fundamental group of the total space). Layers 1, 2, 3, 4 and 6 are untouched. A search of the tree turned up related material from supplier roadmaps, but no declaration that realises their milestones:

- configuration-space half twists and the algebraic braid group;
- isotopy results for torus homeomorphisms fixing the coordinate circles;
- the closed disc and annulus as punctured surfaces.

The missing milestones include half twists as mapping classes, the Artin isomorphism `B_n ≅ Mod(D_n)`, the presentation of `Mod(S_{0,n})`, linear representatives for the torus, and torus bundles `M_A`.

## The frontier

- **`G`-bundles over the interval and the square (§5.1)** — extend triviality to a structure group `G ≤ Homeo(F)` with a prescribed `G`-identification over `0`. Then do the same over `[0, 1]²` relative to `[0, 1] × {0}`, using the Lebesgue-number subdivision and the gluing of trivializations that now exists. The smooth version follows the same route.
- **Transport and monodromy (§5.2)** — define `τ_γ` from a trivialization of `γ*E`, show that it is well defined up to `G`-isotopy and invariant under homotopy (this needs the square case), and assemble `ρ : π₁(B, b₀) →* π₀G`.
- **Marked discs and half twists (§§1.1, 1.3)** — the isomorphism `Mod(F, P) ≅ Mod(F ∖ P)`, and half twists `H_α` with `H_α² = T_{∂N}` and the braid relations. These are the prerequisites for Artin's theorem in Layer 2, and they rest on supplier mapping class groups from MordellLawrenceVenkatesh and SurfaceGroupCharacterVarieties.
- **Linear representatives on the torus (§4.1)** — show that every self-diffeomorphism of `T²` is smoothly isotopic to `L_A`. This opens torus bundles and their classification in Layer 4. It is independent of Layers 1 to 3.
- **Low-complexity cases (§1.4)** — `Mod(D_1) = 1`, `Mod(D_2) ≅ ℤ` and `Mod(S_{0,3}) ≅ S_3`. These are small checks that pin down the conventions before the general theorems.
