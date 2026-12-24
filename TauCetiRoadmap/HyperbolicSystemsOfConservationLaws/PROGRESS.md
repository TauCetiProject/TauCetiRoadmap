# Progress log: HyperbolicSystemsOfConservationLaws

An append-only record of what landed on the HyperbolicSystemsOfConservationLaws roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"eb61eedf1c2acd5c3c764a46bedca85de222f486","prs":[60431],"roadmap":"HyperbolicSystemsOfConservationLaws","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
## HyperbolicSystemsOfConservationLaws: 2026-12-16 to 2026-12-16 (`eb61eed` to `5eceea9`)

The roadmap's first result is the Friedrichs–Lax symmetry, [`IsEntropyPair.isSymm_hessian_comp_fderiv`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/EntropyPair.html#TauCeti.IsEntropyPair.isSymm_hessian_comp_fderiv). For an entropy pair on a neighbourhood of a state `u`, with each flux Jacobian `Df_j` continuous at `u`, the product `D²η(u)Df_j(u)` is symmetric. This is the fact that makes a system with a convex entropy symmetric hyperbolic. As the roadmap anticipates, the Lean form needs no convexity (TauCeti#60431).

It rests on the new definition of an [entropy pair](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ConservationLaws/EntropyPair.html#TauCeti.IsEntropyPair): the entropy and the fluxes are differentiable on `U`, and each entropy flux has derivative `Dη ∘ Df_j`. It comes with restriction to subsets and accessors for these derivatives. The rest of Layer 1 has not landed: the symmetric hyperbolic form, the entropy variables, Mock's converse, entropy solutions and weak–strong uniqueness.
