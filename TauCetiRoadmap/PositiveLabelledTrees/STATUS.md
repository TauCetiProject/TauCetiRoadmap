<!--tauceti-status:v1 {"roadmap":"PositiveLabelledTrees","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"2/(n+2) probability and interpolated-minimum conditioning; CVS rooting cvs_atRoot; minimum moment bound §1.2; rotation comparison, tightness, interior positivity §1.3","state":"partial"},{"id":"Layer 2","remaining":"giant_firstHit; macroscopic-start limit §2.2; conditional invariance principle §2.3; historical paths §2.4","state":"partial"},{"id":"Layer 3","remaining":"ancestral labels, contour reversal and forest counts §3.1; positivity cost bound §3.2; conditional drop estimates §3.3","state":"untouched"}],"readme_sha":"13eaffcdb3d06f57e2560b73a2156d985a6fac1d094715d19603400cecd7167e","roadmap":"PositiveLabelledTrees","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: PositiveLabelledTrees

This file documents the status of the PositiveLabelledTrees roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite groundwork is in place. The positive tree law is defined and identified as a conditioning, and the first-hit fringe law of §2.1 is proved in both its single-address and simultaneous forms. Rerooting at the minimum (Layer 1), the scaling limits of Layer 2 and the contour-revealing estimates of Layer 3 have not begun.

### Named results

- **The first-hit fringe law** — under the uniform positive tree law, given that a fixed address is a first hit of the level b with m fringe edges, the fringe there is again uniform positive with m edges started at b ([`positiveLaw_real_isFirstHit_hasFringe`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Labelling/HitLaw.html#TauCeti.LabelledTree.positiveLaw_real_isFirstHit_hasFringe)).
- **Independence of the fringes at all first hits** — given the tree pruned at the first hits and the sizes of their fringes, the fringes are independent with the corresponding positive laws, the analogue of Le Gall's Corollary 5.2 ([`positiveLaw_real_agreeOff_firstHits_hasFringe`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Labelling/HitLaw.html#TauCeti.LabelledTree.positiveLaw_real_agreeOff_firstHits_hasFringe)).
- **The Markov property at incomparable addresses** — for an event that does not look below a finite antichain of addresses, the fringes there are independent positive trees started at their labels ([`positiveLaw_real_forall_exists_hasFringe`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Labelling/ConditionedLaw.html#TauCeti.LabelledTree.positiveLaw_real_forall_exists_hasFringe)). Both first-hit results are derived from it.
- **The positive law as a conditioning** — the uniform law on positive trees started at i is the uniform labelled tree conditioned on positive labels ([`positiveLaw_eq_cond`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Labelling/ConditionedLaw.html#TauCeti.LabelledTree.positiveLaw_eq_cond)), and it is a probability measure exactly when the root label is positive.

### Notable definitions and infrastructure

- **Fringe subtrees and grafting for labelled trees** ([`HasFringe`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Labelling/Fringe.html#TauCeti.LabelledTree.HasFringe), [`graft`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Labelling/Fringe.html#TauCeti.LabelledTree.graft)) — fringe labels are stored relative to their root, and grafting is the unique tree that agrees off the descendants of the address with a prescribed fringe. Every counting argument of §§2.1 and 3.1 will go through these two definitions.
- **First hits of a level** ([`firstHits`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Labelling/HitLaw.html#TauCeti.LabelledTree.firstHits)) — an antichain depending only on the tree pruned at it. Because increments have size at most one, a level at or above the start is never jumped over.
- **The positive event and its count** ([`positive`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Labelling/Positive.html#TauCeti.LabelledTree.positive), [`ncard_positive`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Labelling/Positive.html#TauCeti.LabelledTree.ncard_positive)) — its cardinality is PlanarMaps' `positiveLabelCount`, which ties the probabilistic layer to the enumeration.

### Roadmap coverage

Layer 1 is partial. Its §1.1 has the positive event, the law, nonemptiness exactly for positive root labels and the conditioning identity on the vertex event. Still missing from §1.1 are the probability 2/(n+2), the interpolated-minimum form of the conditioning, the scaled pair `shifted`, contour `visit` and `ancestor`, and the CVS statements `cvs_atRoot`, `RootedQuad` and `forgetMark`. Nothing for §§1.2–1.3 (minimum counts, the rotation comparison, tightness and interior positivity) appears in the tree index. Layer 2 is partial: in §2.1, `firstHit_law` is proved in both forms, but `giant_firstHit` is not there, and §§2.2–2.4 (the macroscopic start, the conditional invariance principle and historical paths) are untouched. Layer 3 is untouched: the index holds no ancestral-label determination, contour reversal, forest counts, lower bound on the cost of positivity or conditional drop estimate.

## The frontier

- **Completing §1.1** — prove P_n(min ℓ ≥ 0) = 2/(n+2) from the two counts of PlanarMaps, extend the conditioning identity to the interpolated minimum for n > 0, and define `visit` and `ancestor`. The count `ncard_positive` is already in place.
- **The giant first hit (§2.1, `giant_firstHit`)** — show that, with high probability, a first hit of the level ⌊a/a_n⌋ carries a fringe with at least (1−δ)n edges. This waits on interior positivity from §1.3.
- **The minimum-corner moment bound (§1.2)** — bound E_{Q_n}M by B_{n+1}/B_n < 12 via the Tutte recurrence and planar duality. It needs only §1.1 and PlanarMaps, so it can proceed in parallel with the limit theory.
- **Forest counts on a revealed contour (§3.1)** — the prefix and suffix completion counts through `positiveLabelCount`. Fringe grafting now gives the needed bijection machinery, but `visit`, `ancestor` and contour reversal must come first.
- **The rotation comparison and `tendsto_rotated` (§1.3)** — these need BrownianSnake's rerooting continuity and unrestricted joint convergence. The tree index here holds nothing for them.
