<!--tauceti-status:v1 {"roadmap":"FunctionSpacesOnDomainsAndBoundaries","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Banach structure for s\u003e1; the extension operator of §1.2 beyond extension by zero; all of §1.3 (embeddings, slit disk, Sobolev inequality, compactness)","state":"partial"},{"id":"Layer 2","remaining":"Banach structure and Lipschitz multipliers of W^{s,p}(∂Ω); chart description; density, boundary Sobolev inequality and compactness","state":"partial"},{"id":"Layer 3","remaining":"range theorem for 1\u003cp\u003c∞ with linear right inverse, surjectivity onto L¹(σ) at p=1, and the trace Sobolev inequality","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"f9260c1059261ff0eaa452ea621fabb84359ec5d01de410c4833f2cbb64cab88","roadmap":"FunctionSpacesOnDomainsAndBoundaries","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: FunctionSpacesOnDomainsAndBoundaries

This file documents the status of the FunctionSpacesOnDomainsAndBoundaries roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has its foundations. Layer 1 has the spaces `W^{s,p}(Ω)` with restriction, Lipschitz multipliers and bi-Lipschitz changes of variables for `0 < s < 1`. Layer 2 has the boundary space as a set, and Layer 3 has its `p = ∞` endpoint. No headline theorem is proved yet. Layers 4 to 10 have not begun.

### Named results

- **Bi-Lipschitz change of variables** — if a chart and its inverse are `K`-Lipschitz, precomposition is an isomorphism between the fractional Sobolev spaces of order `0 < s < 1` on its target and its source, with norm bounded in terms of `d`, `s`, `p` and `K` only ([`fractionalSobolevEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/ChangeOfVariables.html#OpenPartialHomeomorph.fractionalSobolevEquiv), [`norm_fractionalSobolevEquiv_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/ChangeOfVariables.html#OpenPartialHomeomorph.norm_fractionalSobolevEquiv_le)).
- **Lipschitz multipliers** — for `0 < s < 1`, a bounded `K`-Lipschitz `χ` satisfies `[χf]^p_{s,p,Ω} ≤ C([f]^p_{s,p,Ω} + ‖f‖^p_{L^p(Ω)})` with `C` independent of `Ω`, so it multiplies `W^{s,p}(Ω)` into itself ([`exists_slobodeckijEnergy_smul_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Domain.html#TauCeti.exists_slobodeckijEnergy_smul_le)).
- **Extension by zero** — an element of `W^{s,p}(Ω)` vanishing outside a compact subset of `Ω` extends by zero into `W^{s,p}(U)` for every open `U ⊇ Ω`, including `ℝ^d`. This is the first step of §1.2's extension theorem ([`extendByZeroLpₗᵢ_mem_fractionalSobolevSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/ExtendByZero.html#TauCeti.extendByZeroLpₗᵢ_mem_fractionalSobolevSet)).
- **The trace range at `p = ∞`** — every `K`-Lipschitz function on the boundary of a bounded open set is the boundary value of a `K`-Lipschitz function in `W^{1,∞}(Ω)`, by McShane's extension ([`exists_w1pTop_eqOn_frontier_of_lipschitzOnWith`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/W1p/Lipschitz/Extension.html#TauCeti.exists_w1pTop_eqOn_frontier_of_lipschitzOnWith)). The PDE roadmap's [Lipschitz representative of a `W^{1,∞}` class](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/LipschitzDomain/Trace/Infinity.html#TauCeti.W1p.exists_lipschitzWith_ae_eq_frontierTraceTop) gives the other inclusion.
- **Minkowski's inequality for the boundary energy** — for `1 ≤ p < ∞`, the boundary seminorm `[g]_{s,p,∂Ω}` is subadditive ([`boundaryEnergy_add_rpow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundaryEnergy_add_rpow_le)).

### Notable definitions and infrastructure

- **`W^{s,p}(Ω)` of every order.** For `0 < s < 1`, [`fractionalSobolevSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Domain.html#TauCeti.fractionalSobolevSet) is [the image of the Banach space `FractionalSobolev`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Domain.html#TauCeti.fractionalSobolevSet_eq_range_toLp) on `volume.restrict Ω`, so the low-order theory can be worked on a complete space. For `s > 1`, [`higherFractionalSobolevSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Domain.html#TauCeti.higherFractionalSobolevSet) asks for finite energy of the top derivatives. So far it is only a set.
- **The boundary space.** [`boundarySobolevSet`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundarySobolevSet) is the target of Gagliardo's trace theorem. It is defined against the [surface measure](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/Boundary.html#TauCeti.boundaryMeasure), `(d − 1)`-dimensional Hausdorff measure on the frontier, and so far it has no norm or Banach structure.
- **Precomposition with bounded distortion.** [`FractionalSobolev.compOfMapLeSmul`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Fractional/ChangeOfVariables.html#TauCeti.FractionalSobolev.compOfMapLeSmul) pulls back along any map that distorts the base measure and the Gagliardo measure by bounded factors. It is what §1.2's flattening and §2.2's chart comparison will need.

### Roadmap coverage

**Layer 1 is partial.** §1.1 has its definitions, restriction, Lipschitz multipliers and changes of variables. Its remaining item is the norm and completeness of `W^{s,p}(Ω)` for `s > 1`. In §1.2 only the extension by zero exists. §1.3 (monotonicity, the first-order embedding, the slit disk, the fractional Sobolev inequality, compactness) has nothing: searches for its named statements found none.

**Layer 2 is partial.** §2.1 has the definitions, invariance under change of class and Minkowski's inequality, but no Banach structure and no boundary multiplier bound. §2.2 and §2.3 are not begun.

**Layer 3 is partial.** The §3.3 endpoint `p = ∞` holds in both directions. The range theorem for `1 < p < ∞`, the surjectivity onto `L¹(σ)` and the trace Sobolev inequality are absent.

**Layers 4 to 10 are untouched.** These are the compact trace, higher-order traces, Stein's operator, interpolation, Lions–Magenes, the Rychkov spaces and Jones' theorem. Searching the tree index for their named statements and key terms found nothing.

## The frontier

- **Extension of order `0 < s < 1` (§1.2)** — even reflection from the half-space, then flattening by the new change of variables and gluing with the multiplier bound and the Lipschitz partition of unity. Reflection is the one ingredient not yet in place. This operator unlocks the restriction-space description, density and all of §1.3.
- **`W^{s,p}(∂Ω)` as a Banach space (§2.1)** — completeness by Fatou's lemma along an a.e. convergent subsequence, and the bound for Lipschitz multipliers on the boundary. The domain multiplier argument is the model.
- **`W^{s,p}(Ω)` for `s > 1` as a Banach space** — completeness of `higherFractionalSobolevSet` with its norm, which finishes §1.1.
- **The trace onto `L¹(σ)` at `p = 1` (§3.2)** — Gagliardo's nonlinear lifting needs only the PDE roadmap's charts and trace, so it can start now.
- **Stein's extension operator (Layer 6)** — the Whitney decomposition, the regularized distance and Stein's function are not begun. The lane is independent of Layers 1–5 and unblocks Layer 7.
