<!--tauceti-status:v1 {"roadmap":"GibbsSpecificationsGeneralSpinAndPseudolikelihood","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"only the prose remark that absolute summability forces a finite a priori measure (Georgii (2.14))","state":"partial"},{"id":"Layer 2","remaining":"nonemptiness of the Gibbs set on standard Borel spin spaces (4.23(a)) and the closed-graph theorem (4.23(c))","state":"partial"},{"id":"Layer 3","remaining":"Dobrushin uniqueness and existence for general spins, oscENNReal, the oscillation bound and Georgii's criterion","state":"untouched"},{"id":"Layer 4","remaining":"Markov specifications and their correspondence with positive stochastic matrices (4.2) and homogeneous potentials (4.3)","state":"partial"},{"id":"Layer 5","remaining":"contrast definitions, conditional limit theorems (5.2), coding and pseudolikelihood consistency (5.3), normality and the coding test (5.4)","state":"partial"}],"readme_sha":"3a03c75034be19949c6f22186225a975d47dba502bf9b1f0b5269adcba145fd1","roadmap":"GibbsSpecificationsGeneralSpinAndPseudolikelihood","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: GibbsSpecificationsGeneralSpinAndPseudolikelihood

This file documents the status of the GibbsSpecificationsGeneralSpinAndPseudolikelihood roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is complete except for one prose remark. Layer 2 has its topology and the local-limit and compactness tools, but not yet existence on standard Borel spaces. Layers 4 and 5 have their first headlines: the stationary chain and the coding lemma. Dobrushin's theorem for general spins (Layer 3) has not begun.

### Named results

- **Local limits are Gibbs** — for a uniformly quasilocal specification, every local limit of resampled measures ν_n γ_{Λ_n} is a Gibbs measure (Georgii (4.17)). As a consequence, the Gibbs set is closed for local convergence ([`isGibbs_of_tendsto_bind`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/LocalLimit.html#TauCeti.Specification.isGibbs_of_tendsto_bind)).
- **Quasilocality of Gibbsian specifications** — for an admissible potential with quasilocal Hamiltonians and a σ-finite a priori measure, every cylinder probability γ_Λ(C | ω) is a quasilocal function of the boundary condition ([`isUniformlyQuasilocal_gibbsSpecificationWith`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/Quasilocal.html#TauCeti.Potential.isUniformlyQuasilocal_gibbsSpecificationWith)).
- **Relative compactness of Gibbs sets** — the Gibbs measures of a family of absolutely summable potentials with uniformly bounded site seminorms have compact closure for local convergence (Georgii (4.23)(b)) ([`isCompact_closure_iUnion_gibbsMeasures`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/Compactness.html#TauCeti.Potential.isCompact_closure_iUnion_gibbsMeasures)).
- **The coding lemma** — for an admissible nearest-neighbour potential and a finite independent set of the graph, the Gibbs kernel is the product of the single-site laws pushed onto the configurations ([`gibbsKernelWith_eq_map_pi_of_isIndepSet`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/Coding.html#TauCeti.Potential.gibbsKernelWith_eq_map_pi_of_isIndepSet)).
- **The stationary Markov chain** — a stochastic matrix with positive entries on a finite set has exactly one stationary Markov chain on ℤ, and the chain is shift-invariant ([`existsUnique_isStationaryMarkovChain`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/MarkovChain.html#TauCeti.existsUnique_isStationaryMarkovChain)).

### Notable definitions and infrastructure

- **The Gibbsian specification with an a priori measure** ([`gibbsSpecificationWith`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/APriori.html#TauCeti.Potential.gibbsSpecificationWith)). Every later layer takes it as input. It agrees with the finite-spin specification under counting measure, and its Gibbs measures are characterised by the DLR equations.
- **The topology of local convergence** ([`localConvergence`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/ProbabilityMeasure/LocalConvergence/Basic.html#TauCeti.localConvergence)) is Hausdorff. It is the weak topology for countable discrete spins and strictly differs from it for real spins. Integrals of bounded local and quasilocal functions are continuous for it, which is what the local-limit theorem uses.
- **Single-site laws** ([`singleSiteLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/SingleSite.html#TauCeti.Potential.singleSiteLaw)), which for a nearest-neighbour potential depend only on the neighbours. They are the objects that the pseudolikelihood contrasts and Dobrushin's oscillation bound will be written in.

### Roadmap coverage

- **Layer 1 (partial).** 1.1–1.3 are proved, including the quasilocal-Hamiltonian clause of the absolute-summability headline and agreement with continuity for finite spins. The one thing not found in the tree is the prose remark that absolute summability forces a finite a priori measure (Georgii (2.14)).
- **Layer 2 (partial).** 2.1 is done. In 2.2, the following are proved: local limits are Gibbs, the Gibbs set is closed, the Gibbs measures are [convex](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Specification.html#TauCeti.Specification.convex_gibbsMeasures), and Gibbs sets are relatively compact. Not proved: nonemptiness on a standard Borel space (4.23(a)) and the closed graph (4.23(c)).
- **Layer 4 (partial).** 4.1 is done; 4.2–4.3 are untouched.
- **Layer 5 (partial).** The 5.1 coding lemma is done, but the contrast definitions (`pseudoLogLik`, `codingLogLik`, `codingInformation`) are not. The abstract [consistency of minimum contrast estimators](https://taucetiproject.org/docs/TauCeti/Statistics/Estimation/MinContrast.html#TauCeti.tendstoInMeasure_of_isMinContrast) of 5.3 is in the tree. 5.2, the coding and pseudolikelihood estimators, and 5.4 are untouched.
- **Layer 3 (untouched)** for general spins. The finite-spin [`dobrushinCoeff`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Dobrushin.html#TauCeti.dobrushinCoeff) and theorem exist, but `oscENNReal` and the general-spin statements do not.

## The frontier

- **Existence on standard Borel spaces (2.2)** — the Gibbs set of an absolutely summable potential with a finite a priori measure is nonempty (Georgii (4.22)–(4.23)(a)). Closedness and relative compactness are in place, so local equicontinuity and the cluster-point argument are what remain.
- **Closed graph (2.2)** — Gibbs measures of Φ_n → Φ in the seminorms converge to Gibbs measures of Φ. This needs Georgii's (4.19), uniform convergence of the specifications on cylinder events, together with the local-limit theorem for varying specifications.
- **Dobrushin's theorem for general spins (Layer 3)** — its prerequisites 1.2 and 1.3 are now in place. What remains is uniqueness under sup_i ∑_j c_{ij} < 1, existence on standard Borel spaces, `oscENNReal`, and Georgii's criterion with the factor |B| − 1.
- **Markov specifications (4.2–4.3)** — positive homogeneous Markov specifications, the transition matrix built from the determining function, and the correspondence with homogeneous nearest-neighbour potentials. The stationary chain these need is done.
- **Contrasts and conditional limit theorems (5.1–5.2)** — the log-pseudolikelihood, the coding log-likelihood and the conditional information, followed by the conditional weak law and the conditional central limit theorem on a coding set. The 5.2 limit theorems depend on MathematicalStatisticsAsymptotic 1.1–1.2. The coding estimator then needs only these, since the abstract minimum-contrast theorem is already available.
