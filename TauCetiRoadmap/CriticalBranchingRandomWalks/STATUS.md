<!--tauceti-status:v1 {"roadmap":"CriticalBranchingRandomWalks","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"tilt normalization, W_n → 0 and lower bound at the boundary (§1.1); the killed sums U_n(a), H_n(a) (§1.2); convergence of D_n (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"2679afbe2a0d045a3c45bd5c2a3f8593e3b049ade0270a489496c3e6eb57ff37","roadmap":"CriticalBranchingRandomWalks","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: CriticalBranchingRandomWalks

This file documents the status of the CriticalBranchingRandomWalks roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 1 exists: the derivative martingale is constructed and shown to be a mean-zero martingale with absolutely convergent generation sums. Its convergence, the killed sums, the renewal-biased spine, Chen's criterion and the Seneta–Heyde scaling have not begun.

### Named results

- **The derivative martingale is a martingale** — when the tilted step law has a first moment, D_n = ∑_{|u|=n} (V(u) − nμ_t) w_n(V(u)) is a martingale for the filtration of the families below each generation ([`martingale_derivativeMartingale`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/DerivativeMartingale.html#TauCeti.BranchingRandomWalk.martingale_derivativeMartingale)), with mean zero ([`integral_derivativeMartingale`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/DerivativeMartingale.html#TauCeti.BranchingRandomWalk.integral_derivativeMartingale)).
- **Absolute summability of the derivative martingale** — under the same first moment, almost surely the signed sum defining D_n converges absolutely at every generation, as §1.1 asks ([`ae_integrable_derivativeWeight`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/DerivativeMartingale.html#TauCeti.BranchingRandomWalk.ae_integrable_derivativeWeight)).
- **Harmonicity of the derivative weights** — in expectation, the children of a parent at x carry exactly its derivative weight; this is the roadmap's identity e^{−y}𝔼∑(y + X_i)e^{−X_i} = ye^{−y} in general form ([`integral_derivativeWeight_succ_add`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/DerivativeMartingale.html#TauCeti.BranchingRandomWalk.integral_derivativeWeight_succ_add)).

### Notable definitions and infrastructure

- **The derivative martingale at a general tilt** ([`derivativeMartingale`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/DerivativeMartingale.html#TauCeti.BranchingRandomWalk.derivativeMartingale)) is centred by nμ_t and normalized by m(t)^n. At the boundary m(t) = 1 with a centred tilted step it [becomes the roadmap's signed sum](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/DerivativeMartingale.html#TauCeti.BranchingRandomWalk.derivativeMartingale_eq_integral_mul_exp) ∑ V(u)e^{−tV(u)}, so no separate normalized object is needed once the boundary is reached.
- **Conditional one-step many-to-one** ([`setLIntegral_lintegral_population_succ`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/ManyToOne.html#TauCeti.BranchingRandomWalk.setLIntegral_lintegral_population_succ)) computes expectations over generation n + 1 on events of the past, the tool the martingale identities of §1.2 will also need.
- **Harmonic path weights** ([`IsHarmonicWeight`](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/HarmonicWeight.html#TauCeti.BranchingRandomWalk.IsHarmonicWeight)), already in the supplier layer, give mean-total-weight and conditional sum rules for any harmonic path weight in [0, ∞]. This is the natural frame for the killed weight e^{−y}R(y) with barrier indicator.

### Roadmap coverage

Layer 1 is partial. In §1.1 the derivative martingale, its integrability, absolute summability and the martingale property are proved, using only a first tilted moment where the roadmap allows square integrability. Still missing from §1.1 are the normalization of an arbitrary tilt with tψ′(t) = ψ(t) to the boundary conditions (B), the almost sure vanishing of W_n at the boundary, the minimum tending to +∞ and the common lower bound on all positions. §1.2 (the killed sums U_n(a), H_n(a) and the limit H_∞(a)) and §1.3 (convergence of D_n and D_∞ = d e^a H_∞(a)) are not begun. Layers 2, 3 and 4 are untouched. A search of the tree index finds no pair law Q_a, no inserted field, no Chen criterion and no Seneta–Heyde statement for branching random walks.

## The frontier

- **Normalizing the tilt and the vanishing of W_n (§1.1).** What remains is the change of displacement X ↦ tX + ψ(t), proof of (B) for the new law, and the identification of the new W_n with W_n(t). After that, almost sure W_n → 0 at the boundary and a common finite lower bound on positions. The additive martingale already [converges almost surely](https://taucetiproject.org/docs/TauCeti/Probability/BranchingRandomWalk/AdditiveMartingale.html#TauCeti.BranchingRandomWalk.ae_tendsto_additiveMartingale); the zero limit at the boundary is what is missing.
- **The killed sums (§1.2).** These need the barrier set G_n(a), the killed many-to-one identity against the walk kernel K_n, and the martingale property and joint measurability of H_n(a). The killed walk kernels exist in RandomWalk/Killed, and the ladder depths are known to form a renewal process. The renewal function R and its harmonicity, which RandomWalksConditionedToStayPositive is to supply, did not turn up in the search.
- **Convergence of the derivative martingale (§1.3).** The squeeze argument giving D_n → D_∞ and D_∞ = d e^a H_∞(a) on the event that no particle goes below −a. It depends on §§1.1–1.2.
- **The renewal-biased spine (Layer 2).** The pair law Q_a by Ionescu–Tulcea and its insertion into an independent field. This is blocked on the pair law and insertion of BranchingRandomWalks §3.3, which the search did not find in the tree.
