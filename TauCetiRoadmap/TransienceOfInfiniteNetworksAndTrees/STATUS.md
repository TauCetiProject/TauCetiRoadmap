<!--tauceti-status:v1 {"roadmap":"TransienceOfInfiniteNetworksAndTrees","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"everything: wired networks, R(a ↔ ∞), exhaustions, Dirichlet at infinity, Nash-Williams criterion, Thomson's bound at infinity and the current","state":"untouched"},{"id":"Layer 2","remaining":"the Green function formula G(a,x) = c(x) R(a ↔ ∞) P_x(τ_a \u003c ∞) and T. Lyons's criterion (transience gives a finite-energy flow)","state":"untouched"},{"id":"Layer 3","remaining":"the biased network and Lyons's theorem: transience for 0 \u003c λ \u003c br T and recurrence for λ \u003e br T (§§3.2–3.3)","state":"partial"}],"readme_sha":"91cf383bcd096feed8ef37a099b6b10dce2d5b673cac400b382769bc4bee6782","roadmap":"TransienceOfInfiniteNetworksAndTrees","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: TransienceOfInfiniteNetworksAndTrees

This file documents the status of the TransienceOfInfiniteNetworksAndTrees roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One of the roadmap's three tree results is in the library: the energy bound for dominated flows (§3.1). So is the branching-number toolkit it relies on. The electrical theory of infinite networks (Layer 1) and the random-walk layer built on it (Layer 2) have not begun, so neither half of Lyons's theorem is proved.

### Named results

- **The energy bound for dominated flows** (Lyons–Peres Proposition 3.4, with an explicit constant). Suppose a flow on a locally finite tree satisfies θ(x) ≤ w_{|x|} c(x) at every non-root vertex. Then its energy ∑ θ(x)²/c(x) is at most (∑ w_n) times its strength. No summability or positivity hypothesis is needed. [`IsFlow.tsum_sq_div_le_tsum_mul_strength`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/MaxFlowMinCut.html#TauCeti.LocallyFiniteTree.IsFlow.tsum_sq_div_le_tsum_mul_strength)
- **The flow characterization of the branching number** (Lyons–Peres (3.4)). br T is the supremum of the t admitting a flow of positive strength bounded by t^(−|x|). [`branchingNumber_eq_sSup_flow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/BranchingNumber.html#TauCeti.LocallyFiniteTree.branchingNumber_eq_sSup_flow). The direction used for transience is stated on its own: [`exists_isFlow_of_lt_branchingNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/BranchingNumber.html#TauCeti.LocallyFiniteTree.exists_isFlow_of_lt_branchingNumber).
- **Max-flow min-cut to infinity on trees.** For non-negative capacities on the non-root vertices, among the flows those capacities bound there is one of largest strength. This is the max-flow min-cut theorem that links flows to cutsets. [`isGreatest_strength`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/MaxFlowMinCut.html#TauCeti.LocallyFiniteTree.isGreatest_strength)

### Notable definitions and infrastructure

- **The branching number** [`branchingNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/BranchingNumber.html#TauCeti.LocallyFiniteTree.branchingNumber) takes values in [0, ∞]. It is 0 exactly on finite trees and at least 1 on infinite ones. It now sits in the library together with rays, cutsets, flows and strength. The README planned to copy these notions from BranchingNumberAndTreePercolation into this roadmap. They can now be used directly instead.
- **The level-cutting theorem for cutsets.** Every cutset contains a whole generation's worth of prefixes up to some depth N. [`IsCutset.exists_level`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Cutset.html#TauCeti.LocallyFiniteTree.IsCutset.exists_level). This is the supplier fact the recurrence half of Lyons's theorem (§3.3) uses to reduce to a finite cutset.
- **The finite electrical theory and recurrence identities**, which Layers 1–2 rest on, are in place. They include Dirichlet's principle, Thomson's bound, the Nash-Williams inequality and the escape probability formula for finite networks. They also include the Green-function identity for Markov kernels, and the criterion that recurrence means infinitely many expected visits ([`escapeProb_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EscapeProbability.html#TauCeti.ElectricalNetwork.escapeProb_eq), [`isRecurrent_iff_tsum_eq_top`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/Recurrence.html#ProbabilityTheory.Kernel.isRecurrent_iff_tsum_eq_top)).

### Roadmap coverage

Layers 1 and 2 are untouched. A search of the library finds none of the following: the walk of an infinite network, wired networks, the resistance to infinity, unit flows to infinity, the exhaustion theorem, Dirichlet's principle at infinity, the Nash-Williams criterion, Thomson's bound at infinity, the current, the Green function formula or T. Lyons's criterion. Layer 3 is partial. §3.1 is done, and its supplier inputs from BranchingNumberAndTreePercolation (§§1.1–1.3, 2.1, 2.3) are in the library. The biased network and both halves of Lyons's theorem (§§3.2–3.3) are not, and both depend on Layers 1–2.

## The frontier

- **Wired networks and the resistance to infinity (§§1.1–1.2).** Nothing is defined yet: neither the locally finite network, its walk kernel, the wired network G_S^W nor R(a ↔ ∞). The exhaustion theorem should follow quickly from the finite [Dirichlet principle](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Energy.html#TauCeti.ElectricalNetwork.isLeast_dirichletEnergy). Every other target depends on this.
- **Thomson's bound at infinity (§1.5, first half).** Every unit flow to infinity has energy at least R(a ↔ ∞). It needs only §1.1, a wiring argument and the finite [Thomson bound](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Flow.html#TauCeti.ElectricalNetwork.effResistance_le_flowEnergy). Together with §2.1 and the §3.1 bound above, it gives Lyons's transience half.
- **The Green function formula (§2.1).** G(a, x) = c(x) R(a ↔ ∞) P_x(τ_a < ∞). The coupling between the walk on N and the walk on the wired network is the longest step. The finite escape probability formula it feeds on is now in the library.
- **Lyons's theorem (§§3.2–3.3).** Still needed: the biased network RW_λ, transience for 0 < λ < br T, and recurrence for λ > br T. The tree-side inputs are all present. Transience waits on §§1.5 and 2.1, and recurrence additionally on the Nash-Williams criterion of §1.4.
- **Dirichlet at infinity, the current, and T. Lyons's criterion (§§1.3, 1.5 second half, 2.2).** All remain. These are off the critical path to Lyons's theorem.
