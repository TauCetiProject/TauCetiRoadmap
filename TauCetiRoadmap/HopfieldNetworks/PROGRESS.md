# Progress log: HopfieldNetworks

An append-only record of what landed on the HopfieldNetworks roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"24abfc0aedfdb0ac065d7c7b4ade1c4fb6fc9857","prs":[64301],"roadmap":"HopfieldNetworks","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
## HopfieldNetworks: 2026-12-21 to 2026-12-21 (`24abfc0` to `02914fb`)

The roadmap opens with its first headline: Hopfield's energy descent, [`hopfieldEnergy_asyncUpdate_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/Hopfield/Energy.html#Matrix.IsSymm.hopfieldEnergy_asyncUpdate_lt), which says that for symmetric weights every single-unit update that changes a configuration strictly lowers the energy (TauCeti#64301). The hypothesis on the diagonal is needed only at the updated unit, which is slightly weaker than the roadmap asks for. The proof follows the roadmap's route through the flip formula [`hopfieldEnergy_bitFlip_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/Hopfield/Energy.html#Matrix.IsSymm.hopfieldEnergy_bitFlip_sub): for symmetric weights, flipping unit `i` changes the energy by `2 s_i h_i − 2 W i i`, with the spin and field taken before the flip.

The objects it rests on landed with it. These are the [local field](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/Hopfield/Energy.html#Matrix.localField), the [Hopfield energy](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/Hopfield/Energy.html#Matrix.hopfieldEnergy), built on Tau Ceti's Ising energy, and the [single-unit update](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/Hopfield/Energy.html#Matrix.asyncUpdate) with the keep-on-a-tie rule. A short API comes with them, including [`asyncUpdate_eq_self_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/Hopfield/Energy.html#Matrix.asyncUpdate_eq_self_iff): an update leaves a configuration fixed exactly when the field vanishes or agrees in sign with the spin. A few lemmas on spins under a bit flip went into the quadratic-binary file. The predicate `IsStableState` of §1.2 has not been defined yet, and nothing from Layers 2 to 5 has landed.
