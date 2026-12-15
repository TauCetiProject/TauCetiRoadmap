<!--tauceti-status:v1 {"roadmap":"FunctionSpacesOnDomainsAndBoundaries","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"W^{s,p}(Ω) of every order, localization and changes of variables, extension for 0\u003cs\u003c1, slit disk, embeddings and compactness","state":"untouched"},{"id":"Layer 2","remaining":"Banach structure and Lipschitz multipliers of W^{s,p}(∂Ω); chart description; density, boundary Sobolev inequality and compactness","state":"partial"},{"id":"Layer 3","remaining":"range theorem for 1\u003cp\u003c∞ with linear right inverse, surjectivity onto L¹(σ) at p=1, and the trace Sobolev inequality","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"f9260c1059261ff0eaa452ea621fabb84359ec5d01de410c4833f2cbb64cab88","roadmap":"FunctionSpacesOnDomainsAndBoundaries","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: FunctionSpacesOnDomainsAndBoundaries

This file documents the status of the FunctionSpacesOnDomainsAndBoundaries roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun. Layer 2 has its definitions: the surface measure, the boundary energy and the set `W^{s,p}(∂Ω)`. Layer 3 has the `p = ∞` endpoint's converse direction. No headline theorem is proved yet. Layer 1's own milestones and Layers 4 to 10 have not been started.

### Named results

- **Lipschitz boundary values are attained in `W^{1,∞}`** — on a bounded open set, every `K`-Lipschitz function on the boundary agrees there with a `K`-Lipschitz function whose restriction to `Ω` lies in `W^{1,∞}(Ω)`, with norm at most `M + K diam Ω + K`. This is McShane's extension, and it is the half of Layer 3's `p = ∞` endpoint that this roadmap owns ([`exists_w1pTop_eqOn_frontier_of_lipschitzOnWith`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/Lipschitz/Extension.html#TauCeti.exists_w1pTop_eqOn_frontier_of_lipschitzOnWith)).
- **Minkowski's inequality for the boundary energy** — for `1 ≤ p < ∞`, the boundary seminorm `[g]_{s,p,∂Ω}` is subadditive, which makes it a seminorm on `W^{s,p}(∂Ω)` ([`boundaryEnergy_add_rpow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundaryEnergy_add_rpow_le)). The matching inequality for the Gagliardo energy on domains is also proved ([`slobodeckijEnergy_add_rpow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Basic.html#TauCeti.slobodeckijEnergy_add_rpow_le)).
- **The boundary energy as a Gagliardo energy** — the boundary energy of order `s` equals the Gagliardo–Slobodeckij energy of order `s − 1/p` for the surface measure, because the kernel exponents `d − 1 + sp` agree ([`boundaryEnergy_eq_slobodeckijEnergy`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundaryEnergy_eq_slobodeckijEnergy)).

### Notable definitions and infrastructure

- **The surface measure** ([`boundaryMeasure`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundaryMeasure)) is `(d − 1)`-dimensional Euclidean Hausdorff measure on the frontier of any set. Every boundary space and trace statement of the roadmap is written against it.
- **The boundary space `W^{s,p}(∂Ω)`** ([`boundarySobolevSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundarySobolevSet)) is the set of `L^p(σ)` classes of finite [boundary energy](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundaryEnergy). It is the target space of Gagliardo's trace theorem. So far it is only a set, with no norm or Banach structure.
- **The supplier space of order `0 < s < 1`.** Tau Ceti's [`FractionalSobolev`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Basic.html#TauCeti.FractionalSobolev) is complete for any measure. This is OperatorsOnBochnerSpaces' space, which Layer 1 is meant to build `W^{s,p}(Ω)` on, but none of Layer 1's own constructions exist yet.

### Roadmap coverage

Layers 2 and 3 are partial. In Layer 2, §2.1 has its definitions, invariance under change of class and Minkowski's inequality. Still missing from §2.1 are the Banach space structure and the bound for Lipschitz multipliers. Nothing from §2.2 (charts) or §2.3 (density, embeddings, compactness) exists. In Layer 3, only the `p = ∞` converse of §3.3 is proved. The range theorem for `1 < p < ∞`, the surjectivity onto `L¹(σ)` at `p = 1`, and the trace Sobolev inequality do not exist. Layer 1 (spaces of every order on open sets, extension of order `0 < s < 1`, the slit disk, embeddings and compactness) is untouched. So are Layers 4 to 10: the compact trace, higher-order traces, Stein's operator, interpolation on domains, Lions–Magenes, the Rychkov spaces and Jones' theorem. Searching the tree index for each layer's named targets and key terms found nothing for these layers.

## The frontier

- **`W^{s,p}(∂Ω)` as a Banach space** — completeness, by Fatou's lemma along an a.e. convergent subsequence, plus boundedness of Lipschitz multipliers. This finishes §2.1 and is the nearest target.
- **The trace onto `L¹(σ)` at `p = 1`** — Gagliardo's nonlinear lifting needs only the PDE roadmap's charts and trace, not the fractional spaces, so it can start now.
- **`W^{s,p}(Ω)` of every order (Layer 1)** — define the spaces for `s > 1` over the derivative fields, and prove restriction, Lipschitz localization and bi-Lipschitz changes of variables. The order-`(0, 1)` case can reuse `FractionalSobolev` on `volume.restrict Ω`.
- **Charts for the boundary spaces (§2.2)** — the comparison of `W^{s,p}(∂Ω)` with `W^{s,p}(ℝ^{d−1})` in charts. Together with §1.2's extension, it is the prerequisite for Gagliardo's trace theorem for `1 < p < ∞`, which also needs Hardy's inequality from HardyHilbertAndCarlemanInequalities.
- **Stein's extension operator (Layer 6)** — the Whitney decomposition, the regularized distance and Stein's function have not been started. This lane is independent of Layers 1–5 and unblocks Layer 7.
