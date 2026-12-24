<!--tauceti-status:v1 {"roadmap":"SemimartingaleIntegration","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the jump identity Δ(V●X) = B(V, ΔX) with the jump operator, and agreement with the Stieltjes integral (needs finite-variation processes)","state":"partial"},{"id":"Layer 2","remaining":"ℳ² itself, the predictable quadratic variation ⟨M⟩, the isometric integral, the continuous/discontinuous decomposition, predictable jumps","state":"partial"},{"id":"Layer 3","remaining":"everything but pasting along stopping times: IsSemimartingale, its stability, localization, special semimartingales","state":"partial"},{"id":"Layer 4","remaining":"control processes and their seminorms, measurability of left values, the integral of locally bounded processes, Lenglart's inequality","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"everything after the §9.1 Taylor estimates: integrands g(X₋), Taylor expansion along partitions, and Itô's formula itself","state":"partial"}],"readme_sha":"5d84ceddd4a3ce75cd1bb54f811efcbe70b4c4f15628a4d3b3f9d00cbd299e86","roadmap":"SemimartingaleIntegration","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: SemimartingaleIntegration

This file documents the status of the SemimartingaleIntegration roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is almost done. The elementary integral is now a proved martingale transform, simple processes are dense, and the old grid-based integrands are gone. Two §1.1 targets remain: agreement with the Stieltjes integral, and the jump formula stated with the jump operator. Layers 2, 3, 4 and 9 have their first ingredients, but none of their central objects exists yet: ℳ², ⟨M⟩, semimartingales, control processes and Itô's formula. Layers 5–8 have not begun.

### Named results

- **The elementary integral is a martingale transform** — integrating a simple process against a Banach-valued martingale, through any continuous bilinear pairing, gives a martingale ([`SimpleProcess.martingale_integral`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleProcess/Martingale.html#TauCeti.SimpleProcess.martingale_integral)). Integrating with nonnegative real heights against a submartingale gives a submartingale ([`SimpleProcess.submartingale_integral`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleProcess/Martingale.html#TauCeti.SimpleProcess.submartingale_integral)).
- **Characterization of martingales by elementary integrals** — an adapted integrable process is a martingale exactly when all its elementary integrals are centred ([`StronglyAdapted.martingale_iff_integral_integral_eq_zero`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleProcess/Martingale.html#MeasureTheory.StronglyAdapted.martingale_iff_integral_integral_eq_zero)).
- **Density of simple processes** — for every finite measure on time × Ω, simple processes are dense in the L² space of predictable processes, with values in any normed space ([`SimpleProcess.denseRange_toL2Predictable`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleProcess/Density.html#TauCeti.SimpleProcess.denseRange_toL2Predictable)).
- **Itô isometry for elementary integrals** — against a Hilbert-valued martingale M, the second moment of the integral is the sum of the E[‖v‖²(‖M_{u∧t}‖² − ‖M_{s∧t}‖²)] ([`SimpleProcess.integral_norm_sq_integral_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleProcess/Isometry.html#TauCeti.SimpleProcess.integral_norm_sq_integral_eq)). This is the increment form; the form with d⟨M⟩ awaits ⟨M⟩.
- **Taylor's theorem uniformly on compact sets** — the second-order Taylor remainder of a C² map is o(‖b − a‖²) uniformly for a in a compact set ([`ContDiff.exists_norm_taylor_remainder_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Taylor/UniformOnCompact.html#ContDiff.exists_norm_taylor_remainder_le)).

### Notable definitions and infrastructure

- **Square-integrable predictable integrands** — [`L2Predictable`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Predictable/L2.html#TauCeti.L2Predictable) is L² of the predictable σ-algebra for any measure on time × Ω. The isometric integral of §2.3 will be extended by continuity from it.
- **Convergence uniformly on compacts in probability** — [`TendstoUcp`](https://taucetiproject.org/docs/TauCeti/Probability/Process/TendstoUcp.html#TauCeti.TendstoUcp) is the mode of convergence of every later integral. It already has the §4.5 basics, such as unique limits and almost surely convergent subsequences.
- **Processes up to indistinguishability** — [`AEEqProcess`](https://taucetiproject.org/docs/TauCeti/Probability/Process/AEEqProcess.html#TauCeti.AEEqProcess) is the module of almost surely strongly adapted processes modulo indistinguishability. The space ℳ² of §2.1 is to be carved out of it as a submodule.

### Roadmap coverage

**Layer 1** is partial.
- Done: the martingale, submartingale and characterization theorems, path regularity and Lᵖ integrability of the integral, and density (§1.2).
- Done: the Brownian Itô-integral modules now run on simple processes, and the `StochasticIntegral` module with `ElementaryIntegrand` has left the tree.
- Open: the jump identity Δ(V ●[B] X) = B(V, ΔX), which exists only as a left-limit statement.
- Open: agreement with the Stieltjes integral. The tree has no `HasFiniteVariation` or `stieltjesIntegralProcess`.

**Layer 2** is partial. Landed so far:
- the §2.1 definitions `AEStronglyAdapted` and `AEEqProcess`;
- §2.6 Targets 1–2, conditional Cauchy–Schwarz and the centering lemma;
- the `Lp.ofMeasureLE` map of §2.3;
- the elementary isometry in increment form.

There is no square-integrable-martingale predicate or space, no `predQuadVariation`, and no isometric integral.

**Layers 3, 4 and 9** each have one ingredient and nothing more:
- Layer 3 has the pasting of processes along stopping times, but no `IsSemimartingale`.
- Layer 4 has left values and the level-crossing stopping times of §4.1, and ucp convergence (§4.5 Target 1). It has no `IsControlProcess`, `controlNormSq` or `measurable_leftValue`.
- Layer 9 has the Taylor estimates of §9.1.

**Layers 5–8** are untouched. A search finds no `TendstoEmery`, `semimartIntegral`, quasimartingale or quadratic-variation declarations.

## The frontier

- **Jumps and Stieltjes agreement (§1.1, Targets 5 and 7)** — state `SimpleProcess.jump_integral` with the jump operator; the left-limit lemma already does the work. Then match the integral against finite-variation processes with the Stieltjes integral. That second step needs `HasFiniteVariation` and the Stieltjes integral process from GeneralTheoryOfProcesses §4.2–4.3, neither of which is in the tree.
- **The space ℳ² (§2.1)** — the quotient `AEEqProcess` is ready. Still needed: `IsAESquareIntegrable`, the submodule `SquareIntegrable`, the terminal-value map and completeness. They rest on GeneralTheoryOfProcesses's square-integrable-martingale predicate, which the tree lacks.
- **⟨M⟩ and the isometric integral (§2.2–2.3)** — the increment-form isometry and the density theorem are in place. What remains is the predictable quadratic variation, which needs a Doob–Meyer decomposition (none in the tree), then the isometry with d⟨M⟩ and the extension by continuity.
- **Control processes (§4.1)** — left values and level-crossing stopping times exist. Next come `measurable_leftValue`, the definition `IsControlProcess` with `controlNormSq`.
- **Semimartingales and localization (§3.1)** — the definition `IsSemimartingale` and its stability are open. For the localization theorem, pasting along stopping times is done. Still missing is the gluing lemma for finite-variation processes (`exists_hasFiniteVariation_stopIndicator_eq`), which also waits on finite variation.
