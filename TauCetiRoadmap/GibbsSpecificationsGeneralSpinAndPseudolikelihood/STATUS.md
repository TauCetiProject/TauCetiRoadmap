<!--tauceti-status:v1 {"roadmap":"GibbsSpecificationsGeneralSpinAndPseudolikelihood","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"only the prose remark that absolute summability forces a finite a priori measure (Georgii (2.14))","state":"partial"},{"id":"Layer 2","remaining":"the closed-graph theorem (Georgii (4.23)(c)), via uniform convergence of specifications (4.19)","state":"partial"},{"id":"Layer 3","remaining":"general-spin Dobrushin uniqueness and existence (3.1), Georgii's criterion dobrushin_of_oscillation, and the high-temperature corollary","state":"partial"},{"id":"Layer 4","remaining":"the Gibbs measure of a Markov specification is the chain, every positive chain arises (4.2), and homogeneous potentials (4.3)","state":"partial"},{"id":"Layer 5","remaining":"contrast definitions, frequency lemma and conditional CLT (5.2), coding and pseudolikelihood estimators (5.3), and 5.4","state":"partial"}],"readme_sha":"3a03c75034be19949c6f22186225a975d47dba502bf9b1f0b5269adcba145fd1","roadmap":"GibbsSpecificationsGeneralSpinAndPseudolikelihood","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: GibbsSpecificationsGeneralSpinAndPseudolikelihood

This file documents the status of the GibbsSpecificationsGeneralSpinAndPseudolikelihood roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 has reached its main summit: Gibbs measures exist, and form a compact set, on standard Borel spin spaces. Only the closed-graph theorem is missing there, and Layer 1 lacks only a prose remark. Layers 3, 4 and 5 are each partial. Layer 3 has the oscillation bounds but not Dobrushin's theorem, Layer 4 lacks the correspondence theorem, and Layer 5 has no contrasts or estimators.

### Named results

- **Existence and compactness of Gibbs measures** — on a standard Borel spin space with a finite nonzero a priori measure, the Gibbs measures of an absolutely summable potential with bounded measurable energies form a nonempty set that is compact for local convergence (Georgii (4.23)(a)) ([`gibbsSet_nonempty_isCompact`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/Existence.html#TauCeti.Potential.gibbsSet_nonempty_isCompact)).
- **Local limits are Gibbs** — for a uniformly quasilocal specification, every local limit of resampled measures ν_n γ_{Λ_n} is Gibbs, so the Gibbs set is closed (Georgii (4.17)) ([`isGibbs_of_tendsto_bind`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/LocalLimit.html#TauCeti.Specification.isGibbs_of_tendsto_bind)).
- **The oscillation bound on Dobrushin's coefficients** — for an admissible potential, c_{ij} ≤ ½ ∑_{B ∋ i,j} δ(Φ_B), with a sharper tanh form, and the row sums are at most ½ ∑_{B ∋ i} (|B| − 1) δ(Φ_B) (proof of Georgii (8.8)) ([`dobrushinCoeff_gibbsKernelWith_le`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/Oscillation.html#TauCeti.Potential.dobrushinCoeff_gibbsKernelWith_le)).
- **The coding lemma** — given the configuration off a finite independent set, the spins in it are independent, each with its single-site law ([`gibbsKernelWith_eq_map_pi_of_isIndepSet`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/Coding.html#TauCeti.Potential.gibbsKernelWith_eq_map_pi_of_isIndepSet)). It drives the [conditional weak law on coding sets](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/WeakLaw.html#TauCeti.Potential.tendstoInMeasure_codingAverage).
- **The stationary Markov chain** — a stochastic matrix with positive entries has exactly one stationary Markov chain on ℤ ([`existsUnique_isStationaryMarkovChain`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Markov/Chain.html#TauCeti.existsUnique_isStationaryMarkovChain)).

### Notable definitions and infrastructure

- **The Gibbsian specification with an a priori measure** ([`gibbsSpecificationWith`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential/APriori.html#TauCeti.Potential.gibbsSpecificationWith)), which every later layer takes as input.
- **The topology of local convergence** ([`localConvergence`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/ProbabilityMeasure/LocalConvergence/Basic.html#TauCeti.localConvergence)). Its compactness criterion, under which measures with dominated finite marginals form a compact set, is what the existence theorem rests on.
- **The extended oscillation** ([`oscENNReal`](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Potential.html#TauCeti.Potential.oscENNReal)), which is infinite exactly for unbounded energies. With it, Georgii's criterion allows an unbounded self-potential, because 0 · ∞ = 0.

### Roadmap coverage

- **Layer 1 (partial).** 1.1–1.3 are proved. The tree has no counterpart to the prose remark that absolute summability forces a finite a priori measure (Georgii (2.14)).
- **Layer 2 (partial).** 2.1 is done. In 2.2, the following are proved: local limits are Gibbs, existence and compactness on standard Borel spaces, convexity, and relative compactness. The closed-graph theorem (4.23)(c) is not.
- **Layer 3 (partial).** In 3.2, `oscENNReal`, the oscillation bound and the row-sum estimate are proved. Not found: Georgii's criterion as a theorem concluding uniform quasilocality and sup_i ∑_j c_{ij} < 1, the high-temperature corollary, and all of 3.1 for general spins. The only uniqueness theorem in the tree is the [finite-alphabet Dobrushin theorem](https://taucetiproject.org/docs/TauCeti/Probability/Gibbs/Dobrushin.html#TauCeti.Specification.existsUnique_isGibbs_of_dobrushin).
- **Layer 4 (partial).** 4.1 is done. Of 4.2, the following are in: the definition, the transition matrix of (3.7) with its row sums, Comment (3.2) and the recovery identity. The theorems that the Gibbs measure is the chain and that every positive chain arises are not, and 4.3 is untouched.
- **Layer 5 (partial).** The coding lemma, the conditional weak law of 5.2, and the abstract [minimum-contrast consistency](https://taucetiproject.org/docs/TauCeti/Statistics/Estimation/MinContrast.html#TauCeti.tendstoInMeasure_of_isMinContrast) are proved. Still missing: the contrasts `pseudoLogLik`, `codingLogLik` and `codingInformation`, the frequency lemma, the conditional CLT, both estimators, and 5.4.

## The frontier

- **Georgii's criterion (3.2)** — what remains is to package the proved row-sum bound into `sup_i ∑_{B ∋ i} (|B| − 1) δ(Φ_B) < 2 ⇒ sup_i ∑_j c_{ij} < 1`, and to prove the quasilocality clause from the tail of the oscillation series. Both inputs are in place.
- **Dobrushin's theorem for general spins (3.1)** — uniqueness under sup_i ∑_j c_{ij} < 1 via the comparison theorem (8.20), and existence on standard Borel spaces through projective limits. The high-temperature corollary waits on this.
- **The Gibbs measure of a Markov specification (4.2–4.3)** — existence and uniqueness of the Gibbs measure, and its identification as the stationary chain of the (3.7) matrix. Also the converse (every positive chain arises), then `homogeneousPotential` and Corollary (3.9). The stationary chain, Comment (3.2) and the recovery identity are already proved.
- **Closed graph (2.2)** — Gibbs measures of Φ_n → Φ converge to Gibbs measures of Φ. This needs Georgii's (4.19) and the local-limit theorem for varying specifications.
- **Contrasts and the conditional CLT (5.1–5.2)** — the log-pseudolikelihood, the coding log-likelihood, the conditional information, the frequency lemma and the conditional central limit theorem. The CLT depends on MathematicalStatisticsAsymptotic 1.2.
