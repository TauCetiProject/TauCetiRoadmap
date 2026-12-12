<!--tauceti-status:v1 {"roadmap":"ArithmeticDynamics","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"reduction of points, homogeneous lifts and rational maps of P1, PGL2 conjugation, moduli; the hard direction of 0.12; 0.5 with repeated factors","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"sphere maps, Berkovich line and potential theory (2.1-2.5), escape rates, Julia sets, canonical measures; SMB limit as component entropy","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"the Lattes map itself (6.3) and everything built on it; families, specialization and orbit intersections","state":"partial"}],"readme_sha":"39d630c7fc7bd2455521523b8f658f0651de0be692a91371dccd1784026ad34d","roadmap":"ArithmeticDynamics","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: ArithmeticDynamics

This file documents the status of the ArithmeticDynamics roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The measure-entropy groundwork of Layer 2 (§§2.6–2.7) is now largely complete, including Shannon–McMillan–Breiman. Layer 0 has orbits, preperiodicity and the resultant of binary forms, but not yet rational maps of ℙ¹. None of the summits has begun: canonical heights, the cycle theorems for z² + c, equidistribution, Stoll's theorem and the orbit-intersection results.

### Named results

- **The Shannon–McMillan–Breiman theorem** — for a measure-preserving map and a finite partition P, −log μ(Pⁿ(x))/n converges almost everywhere to an invariant function whose integral is the entropy rate. For ergodic maps the limit is the entropy rate itself ([`ae_tendsto_neg_log_measureReal_div_informationRate`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/ShannonMcMillanBreiman.html#TauCeti.ae_tendsto_neg_log_measureReal_div_informationRate), [ergodic form](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/ShannonMcMillanBreiman.html#TauCeti.ae_tendsto_neg_log_measureReal_div_partitionEntropyRate)).
- **Measure entropy is bounded by covering entropy** — Goodwyn's inequality bounds the entropy of an invariant measure on a compact space by the topological entropy ([`measureEntropy_le_coverEntropy`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/Goodwyn.html#TauCeti.measureEntropy_le_coverEntropy)). For an ergodic measure, the stronger bound uses the lower covering entropy of any set of positive measure ([`measureEntropy_le_coverEntropyInf`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/PositiveSetCover.html#TauCeti.measureEntropy_le_coverEntropyInf)). A [fixed-point mixture](https://taucetiproject.org/docs/TauCeti/Examples/Dynamics/Ergodic/MeasureEntropy/FixedPointMixture.html#TauCeti.MeasureEntropyExamples.coverEntropyInf_lt_measureEntropy_fixedPointMixture) shows that the stronger bound needs ergodicity.
- **Entropy of the ergodic decomposition** — the entropy of an invariant measure is the integral of the entropies of its ergodic components, with +∞ allowed ([`measureEntropy_eq_lintegral_ergodicComponentKernel`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/Decomposition.html#MeasureTheory.MeasurePreserving.measureEntropy_eq_lintegral_ergodicComponentKernel)).
- **Lyubich's fibre bound** — on a standard Borel space, if almost every point has d predecessors, each with conditional weight 1/d, the entropy is at least log d. This is the input the roadmap uses to compare entropy with degree ([`ofReal_log_le_measureEntropy_of_ae_condDistrib`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/MeasureEntropy/Predecessor.html#TauCeti.ofReal_log_le_measureEntropy_of_ae_condDistrib)).
- **The resultant as a Nullstellensatz certificate** — for binary forms F and G there are forms A and B with A·F + B·G = Res(F, G)·X_k^(m+n−1). This gives the relative primality needed for the lower height bound of a lift ([`exists_mul_add_mul_eq_C_binaryResultant_mul_X_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/BinaryForm.html#MvPolynomial.IsHomogeneous.exists_mul_add_mul_eq_C_binaryResultant_mul_X_pow)).

### Notable definitions and infrastructure

- **Forward orbits and preperiodic points** ([`forwardOrbit`](https://taucetiproject.org/docs/TauCeti/Dynamics/ForwardOrbit.html#Function.forwardOrbit), [`IsPreperiodicPt`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/Preperiodic.html#Function.IsPreperiodicPt)) — the objects the whole roadmap studies. They come with the criterion that a point is [preperiodic iff its orbit is finite](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/Preperiodic.html#Function.isPreperiodicPt_iff_finite_forwardOrbit), and with transport along semiconjugacies.
- **The resultant of binary forms with formal degrees** ([`binaryResultant`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/BinaryForm.html#MvPolynomial.binaryResultant)) — it will decide when a pair of forms defines a rational map of ℙ¹, and when that map has good reduction.
- **Conditional entropy given a σ-algebra** ([`condExpPartitionEntropy`](https://taucetiproject.org/docs/TauCeti/InformationTheory/CondExpPartitionEntropy.html#TauCeti.condExpPartitionEntropy)) — with its chain rule, this underlies the future formula, the fibre bound and, through conditional information along filtrations, Shannon–McMillan–Breiman.

### Roadmap coverage

**Layer 0** is partial. Orbits, preperiodicity and semiconjugacies are done (§§0.1–0.2, 0.7–0.8), as are the resultant and its certificate (§§0.4, 0.9, 0.15). §0.12 has only one direction. §0.5 is proved only for forms without repeated factors. Reduction of points, homogeneous lifts, rational maps of ℙ¹, PGL₂ conjugation and the moduli spaces have not started.

**Layer 2** is partial. §§2.6–2.7 are largely done, and their two previously missing theorems are now proved. It is not established here whether the limit in Shannon–McMillan–Breiman has been identified with the entropy rates of the ergodic components. The analytic side has not started: sphere maps, the Berkovich line, potential theory, escape rates, Julia sets and canonical measures (§§2.1–2.5, 2.8 onward).

**Layer 6** is partial only in a preparatory sense. The division-polynomial resultant identities behind the good reduction of the Lattès map are in, but the map itself is not.

**Layers 1, 3, 4 and 5** are not established either way by the available material.

## The frontier

- **Homogeneous lifts and rational maps of ℙ¹ (§§0.16–0.19)** — the next step in Layer 0, now that the resultant is in place. The resultant under a linear substitution (§0.13) is still needed, both for conjugation and for the second half of §0.12.
- **The Lattès map f_{E,n} (§6.3)** — its resultant and good-reduction inputs are ready. It waits on rational maps of ℙ¹.
- **Meromorphic sphere maps and the analytic line (§§2.1–2.2)** — the entropy interfaces are ready for the canonical-measure arguments, but those arguments need these carriers. §2.2 also needs Layer 0's rational maps.
- **Degree and topological entropy (§2.67)** — the entropy inequalities it uses are now proved. It still needs polynomial-size Bowen nets and the Lyubich transfer limit.
- **Canonical heights (Layer 1)** — the height bounds for a lift (§1.4) can use the Nullstellensatz certificate. They wait on homogeneous lifts and on the Tate limit from HeightsRationalPointsAndObstructions.
