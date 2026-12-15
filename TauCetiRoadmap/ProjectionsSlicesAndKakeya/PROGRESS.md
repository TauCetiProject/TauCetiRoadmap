# Progress log: ProjectionsSlicesAndKakeya

An append-only record of what landed on the ProjectionsSlicesAndKakeya roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"c90916833d41c7522375c48505e21c1fcfe3ebd3","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#14132"],"roadmap":"ProjectionsSlicesAndKakeya","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
## ProjectionsSlicesAndKakeya: 2026-12-08 to 2026-12-08 (`c909168` to `d5573ad`)

The first work on this roadmap proves the averaging identity for energies, [`setLIntegral_energy_map_planeLineProj`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Energy.html#TauCeti.setLIntegral_energy_map_planeLineProj): for an s-finite measure `μ` on the plane and any real `α`, the integral over directions `θ ∈ [0, π)` of the `α`-energy of the projected measure is a constant `C_α = ∫ |cos θ|^(−α)` times the `α`-energy of `μ` (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/14132). This is the computation that will drive Kaufman's and Marstrand's projection theorems below dimension one. The constant is shown to be [finite exactly when `α < 1`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Energy.html#TauCeti.setLIntegral_abs_cos_rpow_lt_top_iff), which is the property Kaufman's theorem needs. The roadmap's closed form `√π Γ((1 − α)/2) / Γ(1 − α/2)` and the limit `C_α (1 − α) → 2` are not part of it.

Underneath sits the projection itself, [`planeLineProj`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Basic.html#TauCeti.planeLineProj), the inner product with `(cos θ, sin θ)`. It comes with the basic facts the roadmap lists: Lipschitz bounds, joint continuity in direction and point, the polar formula `r cos(θ − φ)`, reflection under `θ ↦ θ + π`, and the bound [`dimH_image_planeLineProj_le`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/PlaneProjection/Basic.html#TauCeti.dimH_image_planeLineProj_le), which says that a projection has dimension at most `min(dim A, 1)`. Two general lemmas were needed along the way: a lower integral of a periodic function over one period does not depend on where the period starts, and `t^s` fails to be integrable at the origin when `s ≤ −1`.

Riesz capacity has not been defined yet, so Kaufman's theorem and Marstrand's projection theorem cannot be stated. Nothing has landed yet for positive-length projections, slices or Kakeya sets.
