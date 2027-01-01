<!--tauceti-status:v1 {"roadmap":"FunctionSpacesOnDomainsAndBoundaries","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"completeness for s\u003e1; density and the restriction-space description (§1.2); §1.3 beyond the first-order embedding","state":"partial"},{"id":"Layer 2","remaining":"Banach structure and Lipschitz multipliers of W^{s,p}(∂Ω); chart description; density, boundary Sobolev inequality and compactness","state":"partial"},{"id":"Layer 3","remaining":"range theorem for 1\u003cp\u003c∞ with linear right inverse, surjectivity onto L¹(σ) at p=1, and the trace Sobolev inequality","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"f9260c1059261ff0eaa452ea621fabb84359ec5d01de410c4833f2cbb64cab88","roadmap":"FunctionSpacesOnDomainsAndBoundaries","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: FunctionSpacesOnDomainsAndBoundaries

This file documents the status of the FunctionSpacesOnDomainsAndBoundaries roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 now has its central theorem: `W^{s,p}` of a bounded Lipschitz domain, for `0 < s < 1`, extends to the whole space. It also has the embedding of `W^{1,p}` into `W^{s,p}`. Layers 1 to 3 are partial: the density and compactness theory, the Banach structure of the boundary space and the trace range for `1 ≤ p < ∞` are still missing. Layers 4 to 10 have not begun.

### Named results

- **The extension theorem for `W^{s,p}`** — on a bounded Lipschitz domain, for `0 < s < 1` and `1 ≤ p < ∞`, functions of `W^{s,p}(Ω)` extend to the whole space with the norm controlled by the norm on `Ω` (Di Nezza–Palatucci–Valdinoci, Theorem 5.4). The proof uses even reflection, flattening of the Lipschitz graphs and a partition of unity ([`exists_extension_slobodeckij`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Extension.html#TauCeti.exists_extension_slobodeckij)).
- **The first-order embedding** — for `0 < s < 1`, `W^{1,p}(Ω) ⊆ W^{s,p}(Ω)` with `‖u‖_p + [u]_{s,p,Ω} ≤ C‖u‖_{W^{1,p}(Ω)}`. This holds on the whole space, on a half-space and on a bounded Lipschitz domain, and more generally on any domain with a bounded `W^{1,p}` extension operator ([`w1p_value_mem_fractionalSobolevSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/W1p.html#TauCeti.w1p_value_mem_fractionalSobolevSet)).
- **Bi-Lipschitz change of variables** — if a chart and its inverse are `K`-Lipschitz, precomposition is an isomorphism between the fractional Sobolev spaces of order `0 < s < 1` on its target and source, with norm bounded in terms of `d`, `s`, `p` and `K` alone ([`fractionalSobolevEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/ChangeOfVariables.html#OpenPartialHomeomorph.fractionalSobolevEquiv)).
- **Lipschitz multipliers** — for `0 < s < 1`, a bounded Lipschitz `χ` multiplies `W^{s,p}(Ω)` into itself, with `[χf]^p ≤ C([f]^p + ‖f‖^p_{L^p})` and `C` independent of `Ω` ([`exists_slobodeckijEnergy_smul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Domain.html#TauCeti.exists_slobodeckijEnergy_smul_le)).
- **The trace range at `p = ∞`** — by McShane's extension, every `K`-Lipschitz function on the boundary of a bounded open set is the boundary value of a `K`-Lipschitz function in `W^{1,∞}(Ω)` ([`exists_w1pTop_eqOn_frontier_of_lipschitzOnWith`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/Lipschitz/Extension.html#TauCeti.exists_w1pTop_eqOn_frontier_of_lipschitzOnWith)). The PDE roadmap supplies the other inclusion.

### Notable definitions and infrastructure

- **`W^{s,p}(Ω)` of every order.** For `0 < s < 1`, [`fractionalSobolevSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Domain.html#TauCeti.fractionalSobolevSet) is the image of the Banach space `FractionalSobolev` on `volume.restrict Ω`, so the low-order theory works on a complete space. For `s > 1`, [`higherFractionalSobolevSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Domain.html#TauCeti.higherFractionalSobolevSet) is still only a set.
- **The extension above a Lipschitz graph.** [`normalEpigraphExtensionLp`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Epigraph.html#TauCeti.normalEpigraphExtensionLp) flattens the graph, reflects evenly and unflattens, and is bounded on `L^p` and on `W^{s,p}`. It is the local model behind the extension theorem, and the chart step that §3.1's trace estimate and lifting will reuse.
- **The boundary space.** [`boundarySobolevSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundarySobolevSet) is the target of Gagliardo's trace theorem. It is defined against `(d − 1)`-dimensional Hausdorff measure on the frontier and satisfies Minkowski's inequality, but it has no norm or Banach structure yet.

### Roadmap coverage

**Layer 1 is partial.** §1.1 is done except for the norm and completeness of `W^{s,p}(Ω)` for `s > 1`. In §1.2 the extension theorem is proved, but its two consequences, the restriction-space description and the density of restricted test functions, are not. In §1.3 only the first-order embedding exists: searching the index for monotonicity in `s`, higher-order multipliers, the slit disk, the fractional Sobolev inequality and compactness found nothing. **Layer 2 is partial.** §2.1 has the definitions, invariance under change of class and Minkowski's inequality, but no Banach structure and no multiplier bound. §2.2 and §2.3 have not begun. **Layer 3 is partial.** Only the `p = ∞` endpoint holds. **Layers 4 to 10 are untouched.** No search turned up the compact trace, higher-order traces, Stein's operator, interpolation on domains, Lions–Magenes, Rychkov's spaces or Jones' theorem.

## The frontier

- **Density and the restriction space (§1.2)** — now that the extension exists, what remains is to show that restrictions of `C_c^∞` functions are dense in `W^{s,p}(Ω)`, and that `W^{s,p}(Ω)` is the restriction space of `W^{s,p}(ℝ^d)` with equivalent norms.
- **The rest of §1.3** — monotonicity in `s`, the fractional Sobolev inequality (`eLpNorm_le_slobodeckij`) and compactness (`isCompact_closure_slobodeckij_ball`). The extension theorem reduces the last two to functions on the whole space.
- **The trace estimate of §3.1** — `T` maps `W^{1,p}(Ω)` into `W^{1−1/p,p}(∂Ω)`. The route needs [Hardy's inequality with a power weight](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Hardy.html#TauCeti.hardy_rpow_weight_le), which is in the tree, and the graph flattening above.
- **`W^{s,p}(∂Ω)` as a Banach space (§2.1)** — what remains is completeness via Fatou's lemma along an a.e. convergent subsequence, and the bound for Lipschitz multipliers on the boundary.
- **Stein's extension operator (Layer 6)** — the Whitney decomposition, the regularized distance and Stein's function have not begun. This lane is independent of Layers 1–5 and unblocks Layer 7.
