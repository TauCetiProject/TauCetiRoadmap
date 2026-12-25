<!--tauceti-status:v1 {"roadmap":"SemimartingaleIntegration","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the jump identity Δ(V●X) = B(V, ΔX) with the jump operator, and agreement with the Stieltjes integral (needs finite-variation processes)","state":"partial"},{"id":"Layer 2","remaining":"ℳ² itself, the predictable quadratic variation ⟨M⟩, the isometric integral, jumpSqSum, the continuous/discontinuous decomposition, predictable jumps","state":"partial"},{"id":"Layer 3","remaining":"everything but pasting along stopping times: IsSemimartingale, its stability, localization, special semimartingales","state":"partial"},{"id":"Layer 4","remaining":"IsControlProcess and controlNormSq, measurable_leftValue, stochIntegral and its properties, Lenglart's inequality, §4.2 and §4.7","state":"partial"},{"id":"Layer 5","remaining":"TendstoEmery, the decomposition class, L(X) and its integral; only a ucp subsequence lemma of §5.1 exists","state":"partial"},{"id":"Layer 6","remaining":"good integrators, Lemmas 3.2 and 4.1 of Beiglböck–Siorpaes, quasimartingales are semimartingales, the Bichteler–Dellacherie theorem","state":"partial"},{"id":"Layer 7","remaining":"Émery completeness, control-integrable vector integrands, decompositions of the integrator, maximality of L(X); ucp completeness is done","state":"partial"},{"id":"Layer 8","remaining":"quadratic variation and covariation, the continuous martingale part, the tensor quadratic variation itself, brackets of integrals","state":"partial"},{"id":"Layer 9","remaining":"everything after the §9.1 Taylor estimates: integrands g(X₋), Taylor expansion along partitions, and Itô's formula itself","state":"partial"}],"readme_sha":"5d84ceddd4a3ce75cd1bb54f811efcbe70b4c4f15628a4d3b3f9d00cbd299e86","roadmap":"SemimartingaleIntegration","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: SemimartingaleIntegration

This file documents the status of the SemimartingaleIntegration roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is almost done: the elementary integral is a proved martingale transform and simple processes are dense. Layers 2, 4 and 6–9 have real pieces, but none of the central objects exists yet: ℳ², ⟨M⟩, control processes, the integral of Layer 4, semimartingales, the Émery topology, brackets and Itô's formula. Layer 3 has only pasting along stopping times.

### Named results

- **The elementary integral is a martingale transform** — integrating a simple process against a Banach-valued martingale, through any continuous bilinear pairing, gives a martingale ([`SimpleProcess.martingale_integral`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleProcess/Martingale.html#TauCeti.SimpleProcess.martingale_integral)).
- **Density of simple processes** — for every finite measure on time × Ω, simple processes are dense in the L² space of predictable processes ([`SimpleProcess.denseRange_toL2Predictable`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleProcess/Density.html#TauCeti.SimpleProcess.denseRange_toL2Predictable)).
- **The Itô isometry for simple processes** — for a Banach-valued martingale and any measure ν giving each predictable rectangle (u, v] × A the mass E[1_A ‖M_v − M_u‖²], the second moment of the elementary integral is the L²(ν) norm of the integrand ([`SimpleProcess.lintegral_eNorm_integral_sq_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleProcess/L2Bound.html#TauCeti.SimpleProcess.lintegral_eNorm_integral_sq_eq)). The form with d⟨M⟩ waits on ⟨M⟩.
- **Bessel's inequality for the jumps of a martingale** — for a Hilbert-valued martingale, the expected sum of the squared jumps is at most the second moment of the increment, so the squared jumps are almost surely summable ([`Martingale.lintegral_tsum_eNorm_sub_sq_le`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/JumpSum.html#MeasureTheory.Martingale.lintegral_tsum_eNorm_sub_sq_le)).
- **Uniqueness of extensions of the elementary integral** — two linear extensions that satisfy dominated convergence in ucp agree, up to indistinguishability, on the predictable processes in both domains ([`IsElementaryIntegralExtension.indist`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticIntegral/Extension.html#TauCeti.IsElementaryIntegralExtension.indist)). On ℕ, the discrete stochastic integral is such an extension.

### Notable definitions and infrastructure

- **Integrands for a control process** — [`IsControlIntegrable`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticIntegral/ControlIntegrable.html#TauCeti.IsControlIntegrable) (predictable, with ∫ ‖V‖² dA finite on every path) is the integrand class of §4.3 and has its monotone class principle. The localizing times [`controlTime`](https://taucetiproject.org/docs/TauCeti/Probability/StochasticIntegral/ControlTime.html#TauCeti.controlTime) form a localizing sequence.
- **Convergence uniformly on compacts in probability** — [`TendstoUcp`](https://taucetiproject.org/docs/TauCeti/Probability/Process/TendstoUcp.html#TauCeti.TendstoUcp) is the mode of convergence of every later integral. It has unique limits and [completeness](https://taucetiproject.org/docs/TauCeti/Probability/Process/TendstoUcp.html#TauCeti.exists_tendstoUcp_iff).
- **Square-integrable martingales** — the predicate [`IsSquareIntegrable`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/SquareIntegrable.html#TauCeti.IsSquareIntegrable), with Doob's L² inequality, and the quotient `AEEqProcess` by indistinguishability are the two inputs from which §2.1 is to build the space ℳ².

### Roadmap coverage

- **Layer 1** is partial. Its martingale-transform, regularity and density targets are done. Two remain: the jump identity Δ(V ●[B] X) = B(V, ΔX), which exists only in left-limit form, and agreement with the Stieltjes integral. The tree has no `HasFiniteVariation`.
- **Layer 2** is partial. It has the elementary isometry, the §2.6 conditional lemmas and Bessel's inequality. It has no `IsAESquareIntegrable` or ℳ² submodule, no `predQuadVariation`, no isometric integral, no `jumpSqSum` and nothing from §§2.4–2.5.
- **Layer 3** is partial. Pasting along stopping times is there; there is no `IsSemimartingale`.
- **Layer 4** is partial. Done: left values, the localizing times of §4.1, the integrand class and monotone class principle of §4.3, the basic ucp results of §4.5, and the definition of §4.6 with uniqueness between extensions. Missing: `IsControlProcess`, `controlNormSq`, `stochIntegral`, Lenglart's inequality, §4.2 and §4.7.
- **Layers 5–8** have scattered pieces only:
  - Layer 5 has a ucp subsequence lemma of §5.1, and nothing of the Émery topology.
  - Layer 6 has the quasimartingale definition, [Rao's decomposition](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Quasimartingale/Rao.html#TauCeti.IsQuasimartingale.exists_supermartingale_sub), the Hilbert-basis martingale criteria of §6.3, and Lemma 4.2 of Beiglböck–Siorpaes.
  - Layer 7 has ucp completeness and change of measure.
  - Layer 8 has the bilinear-form space, projection estimates and pathwise limits of §8.4.
- **Layer 9** is partial. Only the Taylor estimates of §9.1 exist.

## The frontier

- **Control processes (§4.1)** — define `IsControlProcess`, `controlNormSq` and `controlMeasure`, and prove `measurable_leftValue`. The localizing times and the integrand class are ready. The abstract limit theorem then becomes `stochIntegral` once its measures are taken to be the control measures at τ_k.
- **The integral of §4.3 and its uniqueness (§4.6)** — after control processes come the approximating sequences, the integral, the control inequality and dominated convergence. Uniqueness would then follow from the landed uniqueness between extensions.
- **The space ℳ² (§2.1)** — `IsSquareIntegrable` and `AEEqProcess` both exist. Still needed: `IsAESquareIntegrable`, the submodule, the terminal-value map and completeness.
- **⟨M⟩ and the isometric integral (§2.2–2.3)** — the isometry against a general ν and density are in place. What remains is the predictable quadratic variation, which needs a continuous-time Doob–Meyer decomposition; a search finds only discrete and grid compensators.
- **Jumps and Stieltjes agreement (§1.1)** — state `SimpleProcess.jump_integral` with the jump operator. Stieltjes agreement waits on finite-variation processes from GeneralTheoryOfProcesses.
