<!--tauceti-status:v1 {"roadmap":"DescentSplittingAndPathFollowingMethods","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Cauchy point decrease (2.1) and global convergence of trust-region runs for η = 0 and 0 \u003c η \u003c 1/4 (2.2)","state":"untouched"},{"id":"Layer 3","remaining":"unit-step acceptance (3.1) and BFGS positive definiteness, global and superlinear convergence (3.2)","state":"untouched"},{"id":"Layer 4","remaining":"the chain quadratic and span lemma (4.1) and both lower complexity bounds (4.2)","state":"untouched"},{"id":"Layer 5","remaining":"5.2: resolvents, Minty's theorem, resolvents of maximal monotone graphs, and proximal maps as resolvents","state":"partial"},{"id":"Layer 6","remaining":"Fejér monotonicity (6.1) and the Krasnosel'skii–Mann, proximal-point, forward–backward and Douglas–Rachford theorems (6.2)","state":"untouched"},{"id":"Layer 7","remaining":"the ergodic gap bound and weak convergence of PDHG","state":"untouched"},{"id":"Layer 8","remaining":"self-concordant barriers with parameter ν through short-step path following (8.1–8.7)","state":"untouched"}],"readme_sha":"832125bf1e177fe79fc73b06900144c907c9c3f99d0cfa9ad37b88a85d829ddc","roadmap":"DescentSplittingAndPathFollowingMethods","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: DescentSplittingAndPathFollowingMethods

This file documents the status of the DescentSplittingAndPathFollowingMethods roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, line searches, is done: Wolfe steps exist, Zoutendijk's theorem holds, and the gradient tends to zero under the angle condition. Layer 5 has begun with firm nonexpansiveness and its characterizations. Trust regions, BFGS, lower complexity bounds, resolvents, splitting, primal–dual hybrid gradient and path following have not started.

### Named results

- **Zoutendijk's theorem** — along a run of Wolfe steps in descent directions, for a function bounded below with Lipschitz gradient, the series ∑ ⟨∇f(xₖ), pₖ⟩² / ‖pₖ‖² converges ([`summable_zoutendijk`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/LineSearch.html#TauCeti.summable_zoutendijk); Nocedal–Wright, Theorem 3.2).
- **Gradient convergence under the angle condition** — if the search directions stay a fixed angle away from orthogonal to the gradient, then ∇f(xₖ) → 0 ([`tendsto_gradient_of_angle`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/LineSearch.html#TauCeti.tendsto_gradient_of_angle)).
- **Existence of strong Wolfe steps** — for a C¹ function bounded below along a descent direction and 0 < c₁ < c₂, c₁ < 1, the strong Wolfe conditions hold on a whole open interval of step lengths ([`exists_Ioo_isStrongWolfeStep`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/LineSearch.html#TauCeti.exists_Ioo_isStrongWolfeStep); Nocedal–Wright, Lemma 3.1).
- **The angle of a quasi-Newton direction** — if B p = −g and B is bounded below by m ≥ 0 along p, then (m/‖B‖)‖g‖‖p‖ ≤ −⟨g, p⟩, so uniformly well-conditioned models satisfy the angle condition ([`div_opNorm_mul_le_neg_inner`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/LineSearch.html#TauCeti.div_opNorm_mul_le_neg_inner)).
- **Characterizations of firm nonexpansiveness** — a map is firmly nonexpansive exactly when its reflection 2T − Id is nonexpansive, and equivalently when ‖Tx − Ty‖² ≤ ⟨x − y, Tx − Ty⟩ ([`iff_lipschitzOnWith_reflection`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/FirmlyNonexpansive.html#TauCeti.FirmlyNonexpansiveOn.iff_lipschitzOnWith_reflection), [`iff_norm_sub_sq_le_re_inner`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/FirmlyNonexpansive.html#TauCeti.FirmlyNonexpansiveOn.iff_norm_sub_sq_le_re_inner); Bauschke–Combettes, Proposition 4.4).

### Notable definitions and infrastructure

- **Wolfe steps as predicates.** [`IsWolfeStep`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/LineSearch.html#TauCeti.IsWolfeStep) and [`IsStrongWolfeStep`](https://taucetiproject.org/docs/TauCeti/Analysis/Optimization/LineSearch.html#TauCeti.IsStrongWolfeStep) encode Nocedal–Wright (3.6) and (3.7). Because the convergence theorems quantify over every run satisfying them, the BFGS layer can reuse them directly.
- **Firm nonexpansiveness.** [`FirmlyNonexpansiveOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Group/FirmlyNonexpansive.html#TauCeti.FirmlyNonexpansiveOn) is defined in a normed group, and its inner-product characterizations are stated through real parts of inner products. This is the notion the resolvent and averaged-iteration layers are built on.

### Roadmap coverage

Layer 1 is done: both milestones of 1.1 and all three of 1.2 have landed, including the one-step decrease estimate behind Zoutendijk. Layer 5 is partial. The content of 5.1 is in place, but as four separate equivalences (with Id − T, with the reflection, and the two inner-product forms) rather than the single `firmlyNonexpansiveOn_tfae` statement the roadmap names. Nothing from 5.2 has landed: no resolvent, no Minty theorem, no identification with proximal maps. Layers 2, 3, 4, 6, 7 and 8 are untouched.

## The frontier

- **Resolvents and Minty's theorem (5.2)** — define `resolvent`, prove Minty's characterization of maximality, and show that resolvents of maximal monotone graphs exist and are firmly nonexpansive. This is now the only gap before Layer 6.
- **The Cauchy point (2.1)** — Cauchy decrease for the trust-region model, with an explicit case for B = 0. After that, the two global convergence theorems of 2.2, which also need the descent lemma from SpectralSteepestDescent.
- **The unit step (3.1)** — eventual acceptance of the unit step for c₁ < 1/2 under the Dennis–Moré-type condition. It uses the new Wolfe predicates and opens the way to BFGS in 3.2.
- **The chain quadratic and the span lemma (4.1)** — independent of every other layer, so it can start at any time.
- **Fejér monotonicity (6.1)** — weak convergence from Fejér monotonicity plus weak cluster points in C. It needs only the weak topology and weak sequential compactness, not 5.2, so it can proceed alongside the resolvent work.
