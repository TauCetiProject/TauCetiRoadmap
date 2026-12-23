# Progress log: SemimartingaleIntegration

An append-only record of what landed on the SemimartingaleIntegration roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"ef08abd3e3d4aaa4f4e8b5ca85899f638b5b0cfc","prs":[64298],"roadmap":"SemimartingaleIntegration","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
## SemimartingaleIntegration: 2026-12-21 to 2026-12-21 (`ef08abd` to `02914fb`)

The roadmap's first result has landed: the density of simple processes ([`SimpleProcess.denseRange_toL2Predictable`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleProcess/Density.html#TauCeti.SimpleProcess.denseRange_toL2Predictable)). For any finite measure on time × Ω, simple processes are dense in [`L2Predictable`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Predictable/L2.html#TauCeti.L2Predictable), the L² space of predictable processes, with values in any normed space (TauCeti#64298). The only hypothesis on the time set is a countable cofinal sequence, which holds for ℕ and [0, ∞). The proof gives more than the roadmap asked for: [an Lᵖ approximation](https://taucetiproject.org/docs/TauCeti/Probability/Process/SimpleProcess/Density.html#TauCeti.SimpleProcess.exists_eLpNorm_sub_lt) by simple processes for every 1 ≤ p < ∞. Around it are the class map from square-integrable predictable processes into that space, with its norm and linearity lemmas, and the fact that indicators of finite unions of elementary predictable sets are simple processes. This finishes §1.2 and supplies the dense domain on which the isometric integral of Layer 2 is to be extended.

The other half of Layer 1 has not started. That half is the general martingale-transform theorem for simple processes, together with their jumps, path regularity and agreement with the Stieltjes integral. The older grid-based elementary integrands are still in place and have not yet been replaced by simple processes.
