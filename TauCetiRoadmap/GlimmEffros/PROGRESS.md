# Progress log: GlimmEffros

An append-only record of what landed on the GlimmEffros roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"79826a8d2e99f793b210295af8fc0d3bfc312d02","prs":[58666],"roadmap":"GlimmEffros","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
## GlimmEffros: 2026-12-13 to 2026-12-13 (`79826a8` to `5979d7e`)

The roadmap's first work is §1.1, the closure properties of smoothness that Miller's proof of the Glimm–Effros dichotomy leans on. [Countable intersections of smooth relations are smooth](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/BorelReducibility.html#Setoid.isSmooth_iInf): given reductions of each relation to equality on Cantor space, the intersection is the kernel of the combined map into a countable power of Cantor space (TauCeti#58666). Alongside it, the [kernel of a measurable map](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/BorelReducibility.html#Setoid.isSmooth_ker) into a countably separated space is smooth, and so is the [universal relation](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/BorelReducibility.html#Setoid.isSmooth_top), which is where the transfinite recursion of §2.3 starts. Together these give the [refinement lemma](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/BorelReducibility.html#Setoid.IsSmooth.inf_ker): cutting a smooth relation down by the kernel of a Borel map keeps it smooth. That is the step §1.3 and every derivative step of §2.2 will use.

The rest of Layer 1 has not started: invariant discrete supersets (Miller's Proposition 2), and smoothness from a local coloring. Nothing has landed yet for the Cantor-space graphs `H_J`, the even/odd choice, the odometer generation of E₀, the local G₀ dichotomy, Proposition 11 or the dichotomy itself.
