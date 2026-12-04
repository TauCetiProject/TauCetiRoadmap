<!--tauceti-status:v1 {"roadmap":"SymmetricHyperbolicSystems","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"finite propagation speed (2.2), uniqueness, integrated energy identity, L2 energy estimate and time reversal (2.3)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"difference-quotient identity for the scheme and uniform higher-order bounds","state":"untouched"},{"id":"Layer 6","remaining":"compactness, existence of a classical solution for A0 = 1, convergence of the scheme","state":"untouched"},{"id":"Layer 7","remaining":"C_b-infinity bounds for the normalized coefficients and the general existence theorem 7.3","state":"partial"}],"readme_sha":"51bf88c786abda28745d9d0f03877bc6ea194fa3b2af4205154d7b0e3df14d9a","roadmap":"SymmetricHyperbolicSystems","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: SymmetricHyperbolicSystems

This file documents the status of the SymmetricHyperbolicSystems roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The setup layer, the grid toolkit and Friedrichs' scheme with its stability theorem are done. The energy method has its pointwise identity but none of its integrated consequences. The general-`A⁰` reduction has its normalization but not its final theorem. Nothing has landed for the higher-order discrete bounds or the passage to the limit, so the roadmap does not yet prove that a solution exists.

### Named results

- **Stability of Friedrichs' scheme** — under the CFL condition with symmetric, Lipschitz coefficients, the iterates satisfy `‖u^m‖_h ≤ e^{(nL/2 + M)mk}(‖u⁰‖_h + k Σ_{l<m} ‖g_l‖_h)`. A version that is uniform in the mesh covers grid restrictions of compactly supported data ([`gridNorm_friedrichsIter_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Friedrichs/Energy.html#TauCeti.SymmetricHyperbolic.LatticeGrid.gridNorm_friedrichsIter_le), [`gridNorm_friedrichsIter_le_of_comp_gridPoint`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Friedrichs/Energy.html#TauCeti.SymmetricHyperbolic.LatticeGrid.gridNorm_friedrichsIter_le_of_comp_gridPoint)).
- **The discrete Sobolev inequality** — on any finitely supported lattice state, `|v j|² ≤ Σ_{s ⊆ Fin n} ‖D₊^{1_s} v‖²_h`, with constant `1` independent of `h` and `n` ([`dotProduct_self_le_sum_gridNormSq_fwdQuotPow`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Lattice/Sobolev.html#TauCeti.SymmetricHyperbolic.LatticeGrid.dotProduct_self_le_sum_gridNormSq_fwdQuotPow)).
- **Continuous partial derivatives give `C¹`** — Rudin's Theorem 9.21 on Euclidean space and on space-time `ℝ × ℝⁿ`, with the converse and a strict-differentiability version at a point ([`contDiffOn_one_of_hasDerivAt_prod_single`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/FDeriv/PartialDerivatives.html#TauCeti.contDiffOn_one_of_hasDerivAt_prod_single)).
- **The energy identity** — for a classical solution, `∂ₜ⟪A⁰u, u⟫ + Σⱼ ∂ⱼ⟪Aʲu, u⟫ = ⟪Ku, u⟫ + 2⟪F, u⟫` at every point of the open slab ([`IsClassicalSolution.energy_identity`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Energy.html#TauCeti.SymmetricHyperbolic.LinearSystem.IsClassicalSolution.energy_identity)).
- **Normalization of the time coefficient** — for `A⁰` that is `C¹` and positive definite, `u` solves the system exactly when `(A⁰)^{1/2}u` solves the normalized system with `A⁰ = 1`. The normalized system is symmetric hyperbolic with constant `1` and has the same speeds ([`isClassicalSolution_normalize_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Normalize.html#TauCeti.SymmetricHyperbolic.LinearSystem.isClassicalSolution_normalize_iff)).

### Notable definitions and infrastructure

- **Friedrichs' scheme** ([`friedrichsIter`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Friedrichs/Scheme.html#TauCeti.SymmetricHyperbolic.LatticeGrid.friedrichsIter)) — comes with its perturbed-identity form `P v = v + (h²/2n) Σ D₊D₋ v − k Σ Aⁱ D₀ v`, linearity in the data and the numerical domain of dependence. These are the inputs that consistency in Layer 6 will consume.
- **The multilinear interpolant** ([`interp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SymmetricHyperbolic/Lattice/Interpolation/Basic.html#TauCeti.SymmetricHyperbolic.LatticeGrid.interp)) — continuous, bounded by the grid values, shift-equivariant, compactly supported and Lipschitz with constant controlled by the forward differences. This is what the Arzelà–Ascoli step in §6.1 needs.
- **Uniform derivative bounds for matrix square roots** ([`ContDiff.exists_bound_iteratedFDeriv_sqrt_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Rpow/Bounds.html#ContDiff.exists_bound_iteratedFDeriv_sqrt_comp)) — under a Loewner lower bound `c • 1 ≤ A x`, the square root and the inverse square root of a `C^m` matrix field have bounded derivatives up to order `m`. This is the §7.1 input for keeping the normalized coefficients `C_b^∞`.

### Roadmap coverage

Layers 1, 3 and 4 are done.
- Layer 1 has the partial-derivative criterion, the objects, linearity, the change-of-unknown identity and the speed bound `√n M/λ`.
- Layer 3 has norms, summation by parts, the iterated Leibniz rule, restriction bounds, discrete Sobolev and interpolation.
- Layer 4 has the scheme, the positive-weights lemma, the one-step inequality and stability, together with the symmetry and CFL counterexamples.

Layer 2 is partial: only the pointwise energy identity (§2.1) is proved. §2.2–§2.3 are open apart from a smoothed radius for the cutoff weight.

Layers 5 and 6 are untouched.

Layer 7 is partial. §7.1 and the change-of-variables part of §7.2 are proved. Still open are the claim that the normalized coefficients are `C_b^∞` and the general existence theorem of §7.3.

## The frontier

- **Finite propagation speed (§2.2)** — the local energy inequality on cones and the vanishing theorem, by the weight `ψ(ρ_ε + ct)` and Grönwall. The smoothed radius `ρ_ε` with `‖∇ρ_ε‖ < 1` is in place ([`smoothRadius`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SmoothRadius.html#TauCeti.smoothRadius)).
- **Uniqueness and the `L²` energy estimate (§2.3)** — the integrated energy identity, the Grönwall estimate, uniqueness from §2.2, and time reversal. Uniqueness needs §2.2 first.
- **Difference quotients of the scheme (§5.1–§5.2)** — the identity `D₊^α u^{m+1} = P^{(α)} D₊^α u^m + k R_α^m` and the uniform bounds `Σ_{|α|≤r} ‖D₊^α u^m‖_h ≤ C_r`. All the ingredients are proved: the iterated Leibniz rule, restriction bounds, one-step stability and discrete Sobolev.
- **Existence and convergence for `A⁰ = 1` (Layer 6)** — compactness, identification of the limit, and convergence of the scheme. This needs Layer 5, and §6.3 also needs §2.3.
- **The general Cauchy problem (§7.2–§7.3)** — show that the normalized coefficients are `C_b^∞` from the square-root bounds, then assemble existence from Layer 6. This is blocked on Layer 6 and on §2.2–§2.3.
