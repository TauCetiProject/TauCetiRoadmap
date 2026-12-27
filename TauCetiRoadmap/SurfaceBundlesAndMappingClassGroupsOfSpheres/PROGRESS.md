# Progress log: SurfaceBundlesAndMappingClassGroupsOfSpheres

An append-only record of what landed on the SurfaceBundlesAndMappingClassGroupsOfSpheres roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"5e555adcaed1c12a5de18e65d40313c34defd216","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#19925"],"roadmap":"SurfaceBundlesAndMappingClassGroupsOfSpheres","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
## SurfaceBundlesAndMappingClassGroupsOfSpheres: 2026-12-24 to 2026-12-24 (`5e555ad` to `4cab274`)

The roadmap's first result is in the bundle-theoretic half, at the start of Layer 5: [every fibre bundle over the unit interval is trivial](https://taucetiproject.org/docs/TauCeti/Topology/FiberBundle/UnitInterval.html#FiberBundle.exists_homeomorph_prod_unitInterval). For any fibre `F`, the total space is homeomorphic to `[0, 1] × F` over the base (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/19925). It comes with a version for a bare locally trivial map, [where only a trivialization around each point of the interval is assumed](https://taucetiproject.org/docs/TauCeti/Topology/FiberBundle/UnitInterval.html#TauCeti.exists_homeomorph_prod_unitInterval_of_exists_trivialization). It also comes with a gluing operation on trivializations, which [agrees with the first one below a cut point](https://taucetiproject.org/docs/TauCeti/Topology/FiberBundle/Trivialization.html#Bundle.Trivialization.piecewiseLe_apply_of_le); this is how the proof patches local charts together along the interval.

This is the special case the README sets aside in §5.1: the full structure group `Homeo(F)`, over the interval only, and with no prescribed identification over `0`. The `G`-bundle version, the square `[0, 1]²` and the smooth version are still to come. Transport and monodromy depend on them.
