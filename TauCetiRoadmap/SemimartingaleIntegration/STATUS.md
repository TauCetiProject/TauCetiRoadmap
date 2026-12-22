<!--tauceti-status:v1 {"roadmap":"SemimartingaleIntegration","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1: martingale transform, submartingale and characterization theorems, jumps and Stieltjes agreement; replacing ElementaryIntegrand","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"5d84ceddd4a3ce75cd1bb54f811efcbe70b4c4f15628a4d3b3f9d00cbd299e86","roadmap":"SemimartingaleIntegration","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: SemimartingaleIntegration

This file documents the status of the SemimartingaleIntegration roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun. The density of simple processes among square-integrable predictable processes (§1.2) is proved. The martingale-transform half of Layer 1 is open. Nothing from Layers 2–9 is in the tree yet: square-integrable martingales, semimartingales, the integral on L(X), Bichteler–Dellacherie, brackets and Itô's formula.

### Named results

- **Density of simple processes** — for every finite measure on time × Ω, simple processes with values in any normed space are dense in the L² space of predictable processes. The time set only needs a countable cofinal sequence, which ℕ and [0, ∞) both have ([`SimpleProcess.denseRange_toL2Predictable`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleProcess/Density.html#TauCeti.SimpleProcess.denseRange_toL2Predictable)).
- **Lᵖ approximation by simple processes** — the same argument approximates every strongly predictable process in Lᵖ(ν), for 1 ≤ p < ∞, by simple processes ([`SimpleProcess.exists_eLpNorm_sub_lt`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleProcess/Density.html#TauCeti.SimpleProcess.exists_eLpNorm_sub_lt)).

### Notable definitions and infrastructure

- **The space of square-integrable predictable integrands** — [`L2Predictable`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Predictable/L2.html#TauCeti.L2Predictable) is L² of the predictable σ-algebra, for any measure on time × Ω. A process is sent to its class there by [`IsStronglyPredictable.toL2Predictable`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Predictable/L2.html#MeasureTheory.IsStronglyPredictable.toL2Predictable), and the norm of the class is the L²(ν) norm of the process. Taking ν to be the Doléans measure of ⟨M⟩ gives the integrand space of the isometric integral of Layer 2.
- **Simple processes as a dense subspace** — [`SimpleProcess.toL2Predictable`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleProcess/Density.html#TauCeti.SimpleProcess.toL2Predictable) is the linear map with dense range through which the elementary integral will be extended by continuity.

### Roadmap coverage

Layer 1 is partial. §1.2 (density) is done. §1.1 is open:
- the martingale property of the elementary integral `V ●[B] X` for general simple processes;
- the submartingale and characterization statements;
- jumps `B(V, ΔX)`, càdlàg paths, and agreement with the Stieltjes integral;
- replacing Tau Ceti's grid-based [`ElementaryIntegrand`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticIntegral/Elementary.html#TauCeti.ElementaryIntegrand) by simple processes.

The grid-based integrands are still present, together with their own martingale lemma for real grid integrands on [0, ∞). Layers 2 through 9 are untouched. A search of the tree index finds no semimartingale, Émery-topology, control-process, quasimartingale or bracket declarations, and none of the proposed names `SquareIntegrable`, `predQuadVariation`, `IsSemimartingale`, `semimartIntegral`, `semimartQuadVariation`.

## The frontier

- **The elementary integral is a martingale transform (§1.1)** — prove `SimpleProcess.martingale_integral` for Banach-valued martingales and a continuous bilinear pairing. Then prove the submartingale version for nonnegative heights and the characterization of martingales by centred elementary integrals. The route given in the README, through the bilinear pull-out property of conditional expectation, is ready to follow.
- **Jumps, paths and Stieltjes agreement (§1.1)** — prove `Δ(V ●[B] X) = B(V, ΔX)`, prove that the integral of a càdlàg process is càdlàg, and prove that the integral against a finite-variation process is the pathwise Stieltjes integral.
- **Retire `ElementaryIntegrand` (§1.1, Target 8)** — rewrite the Brownian Itô-integral modules over simple processes and delete the grid structure with its API. The deletion should wait until the §1.1 martingale lemma for simple processes exists, so that the Brownian users can switch to it.
- **The Hilbert space ℳ² (§2.1)** — the next layer starts here. It needs the square-integrable-martingale predicates, the almost-sure limit process and the Doob–Meyer decomposition, all specified in GeneralTheoryOfProcesses.
- **The isometric integral (§2.3)** — the density theorem gives the dense domain. What remains is the predictable quadratic variation ⟨M⟩ of §2.2 and the isometry inequality for simple processes.
