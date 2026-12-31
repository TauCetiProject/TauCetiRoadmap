<!--tauceti-status:v1 {"roadmap":"MetastabilityAndCapacitiesOfMarkovChains","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"e7943a36f629f6acaf0873f5adf47362ccb0923a52e33cf6a79870af07a8c87a","roadmap":"MetastabilityAndCapacitiesOfMarkovChains","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: MetastabilityAndCapacitiesOfMarkovChains

This file documents the status of the MetastabilityAndCapacitiesOfMarkovChains roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four layers are done. These cover capacities between sets, the variational principles of Dirichlet and Thomson, the Green function with the mean hitting time formula and the renewal bound, and the metastability layer: metastable points, sharp exit-time bounds, the principal Dirichlet eigenvalue and the hitting-time bounds on the spectral gap. What is left is a few of the README's suggested examples, plus the extensions it explicitly excludes from scope.

### Named results

- **The mean hitting time formula** — started from the equilibrium measure on `A`, the walk hits `B` in mean time `Σ_y c(y) h_{A,B}(y)/cap(A, B)` ([`meanHittingTime_equilibriumMeasure`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/EquilibriumHittingTime.html#TauCeti.ElectricalNetwork.meanHittingTime_equilibriumMeasure)). It assumes only that every vertex can reach `B`.
- **The renewal bound** — for `y` outside `A ∪ B`, `h_{A,B}(y) ≤ cap({y}, A)/cap({y}, B)`, the renewal argument of Bovier–Eckhoff–Gayrard–Klein ([`hitBefore_le_capacity_div`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Capacity.html#TauCeti.ElectricalNetwork.hitBefore_le_capacity_div)).
- **Sharp bounds on mean exit times** — if a set `U` around `x` sees `B` only through a capacity ratio `δ`, then `(1 − δ) c(U) ≤ cap({x}, B) E_x τ_B` ([`le_ofReal_capacity_mul_meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/MeanExitTime.html#TauCeti.ElectricalNetwork.le_ofReal_capacity_mul_meanHittingTime)), and a matching upper bound holds ([`ofReal_capacity_mul_meanHittingTime_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/MeanExitTime.html#TauCeti.ElectricalNetwork.ofReal_capacity_mul_meanHittingTime_le)). As the roadmap intends, `δ` is a hypothesis and is not derived from metastability.
- **The eigenvalue against exit times** — `1 ≤ λ_B max_y E_y τ_B`, Lemma 4.2 of Bovier–Eckhoff–Gayrard–Klein ([`one_le_dirichletEigenvalue_mul_iSup_meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Dirichlet/ExitTime.html#TauCeti.ElectricalNetwork.one_le_dirichletEigenvalue_mul_iSup_meanHittingTime)). Its companion bound `λ_B Σ c h² ≤ cap` comes from the Rayleigh quotient of the equilibrium potential.
- **The spectral gap from hitting times** — on a connected network with at least two vertices, `γ ≥ 1/max_y E_y τ_z` ([`one_le_spectralGap_mul_iSup_meanHittingTime`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/SpectralGap.html#TauCeti.ElectricalNetwork.one_le_spectralGap_mul_iSup_meanHittingTime)), and in the other direction `γ π(B) ≤ λ_B` ([`spectralGap_mul_measureReal_le_dirichletEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/SpectralGap.html#TauCeti.ElectricalNetwork.spectralGap_mul_measureReal_le_dirichletEigenvalue)). The lower bound also holds for [any reversible kernel](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/MeanHittingTime/SpectralGap.html#ProbabilityTheory.Kernel.IsReversible.one_le_spectralGap_mul).

### Notable definitions and infrastructure

- **The capacity** ([`capacity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Capacity.html#TauCeti.ElectricalNetwork.capacity)) is the unnormalized weighted sum of escape probabilities. Every estimate in Layers 3 and 4 is phrased through it, and between two vertices of a connected network it is the effective conductance.
- **The principal Dirichlet eigenvalue** ([`dirichletEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Dirichlet/Eigenvalue.html#TauCeti.ElectricalNetwork.dirichletEigenvalue)) is a constrained infimum of the Dirichlet energy. It is shown to be [the least eigenvalue outside `B`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/Dirichlet/Eigenvalue.html#TauCeti.ElectricalNetwork.isLeast_dirichletEigenvalue), and it links mean exit times to the spectral gap.
- **Metastable points** ([`IsMetastableSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/MetastableSet.html#TauCeti.ElectricalNetwork.IsMetastableSet)) follow Definition 1.1 of Bovier–Eckhoff–Gayrard–Klein for a single chain. [They are reached fast](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/MetastableSet.html#TauCeti.ElectricalNetwork.meanHittingTime_le_card_div): `E_z τ_M ≤ |V ∖ M|/b`.

### Roadmap coverage

Layers 1 to 4 are all done. Layers 1 and 2 were completed earlier, with Thomson's principle for sets needing only positive capacity. Layer 3 is now complete as well:
- the visits reading of the Green function, which says `g_B(x, y) c(y)` is [the mean number of visits to `y` before `τ_B`](https://taucetiproject.org/docs/TauCeti/Combinatorics/ElectricalNetwork/GreenFunction.html#TauCeti.ElectricalNetwork.lintegral_encard_before_hittingAfter_eq_dirichletGreen_mul_weight);
- the renewal bound.

Every section of Layer 4 has landed (§§4.1–4.5). Several statements are weaker in their hypotheses than the roadmap asks: many need only reachability of `B` rather than a connected network. The roadmap's worked checks are formalized for the weighted triangle and the two-well network, for example `λ_{{2}} = 1 − 1/(2√3)` on the triangle and the exit-time window `482/41 ≤ cap({0}, {4}) E_0 τ_4 ≤ 2496/205`. Birth–death chains have closed forms for capacities, potentials and mean hitting times.

## The frontier

- **The two-well family as the saddle conductance tends to zero**: the README's limiting example, with `ε → 0`, `δ → 0` and both ends of the §4.4 eigenvalue bracket tending to `1`. The tree index has only the fixed network with saddle conductance `1/20`.
- **The exact spectral gap of the triangle**: the README's check `γ = (17 − √3)/12`. The tree index proves only the lower bound `γ ≥ 11/16`.
- **Star graphs with a heavy centre**: a suggested Layer 3 example. No electrical-network instance appears in the tree index.
- **Beyond scope**: the README excludes several extensions:
  - deriving the capacity ratios of §4.2 from metastability, which would give BEGK Theorem 1.3 (i);
  - the low-lying spectrum of `1 − P`;
  - asymptotic exponentiality of exit times.

  Any of these would need a new roadmap.
