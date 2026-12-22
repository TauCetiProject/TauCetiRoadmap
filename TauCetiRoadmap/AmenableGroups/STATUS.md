<!--tauceti-status:v1 {"roadmap":"AmenableGroups","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"monotonicity of the finite test in K and epsilon (5.1); Foelner families under eventual equality along a filter (5.3)","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","remaining":"solvable fixed-point theorem (9.3), solvable groups amenable (9.5), solvable invariant measures (9.6); IsAffineMap comparison and normal-subgroup lemma (9.1)","state":"partial"}],"readme_sha":"9fcc8b902f463f5e346d51099affd44a03580c3929ed7cbca3f50ace15574c50","roadmap":"AmenableGroups","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: AmenableGroups

This file documents the status of the AmenableGroups roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every headline theorem of the roadmap is proved except the solvable form of Markov–Kakutani. The proved ones are Følner's theorem, Tarski's alternative, the paradoxical free group, the Haar `L∞` characterization, Day's fixed point theorem as one equivalence, and the Markov–Kakutani theorem for commuting maps. What remains is the solvable-group part of Layer 9 (§§9.3, 9.5 and the solvable half of §9.6), the §9.1 comparison with Mathlib's convex spaces, and two small lemmas in Layer 5.

### Named results

- **Day's fixed point theorem** — [`amenable_iff_forall_exists_smul_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/Barycenter.html#TauCeti.amenable_iff_forall_exists_smul_eq): a topological group is amenable exactly when every jointly continuous affine action on a nonempty compact convex subset of a Hausdorff locally convex space has a fixed point. The forward direction [needs only point-separating functionals](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/Barycenter.html#TauCeti.exists_forall_smul_eq_of_amenable).
- **The Markov–Kakutani theorem** — [`exists_forall_isFixedPt_of_commute`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MarkovKakutani.html#IsCompact.exists_forall_isFixedPt_of_commute): pairwise commuting continuous affine self-maps of a nonempty compact convex set in a Hausdorff real topological vector space have a common fixed point, without local convexity.
- **Invariant measures for amenable actions** — [`exists_regular_smulInvariantMeasure_of_amenable`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/InvariantMeasure.html#TauCeti.exists_regular_smulInvariantMeasure_of_amenable): a jointly continuous action of an amenable group on a nonempty compact Hausdorff space preserves a regular Borel probability measure.
- **Tarski's alternative** — [`amenable_iff_not_paradoxical_univ`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/Tarski.html#TauCeti.amenable_iff_not_paradoxical_univ): a discrete group is amenable exactly when it is not paradoxical for its left regular action, with no countability assumption. Its paradoxical side rests on the fact that [free groups of rank at least two are not amenable](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/FreeGroup.html#TauCeti.not_amenable_freeGroup).
- **Følner's theorem** — [`amenable_iff_hasFoelnerSets`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/DiscreteFoelner.html#TauCeti.amenable_iff_hasFoelnerSets): a discrete group is amenable exactly when it has Følner sets. For a finitely generated group the test [need only be run on the generators](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/DiscreteFoelner.html#TauCeti.amenable_iff_exists_finset_of_closure_finset_eq_top).

### Notable definitions and infrastructure

- **Means on `UCB(G)` as a compact convex `G`-space** — [amenability](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/Basic.html#TauCeti.Amenable) is defined by invariant means, and the means form a [weak-* compact](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/WeakStar.html#TauCeti.Mean.instCompactSpace) convex set. `G` acts on it jointly continuously, with [fixed points exactly the invariant means](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/FixedPoint.html#TauCeti.Mean.isLeftInvariant_iff_forall_smul_eq). This is the space the solvable theorem of §9.5 is meant to act on.
- **Orbit probabilities** — [`Mean.orbitRadonProbability`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/InvariantMeasure.html#TauCeti.Mean.orbitRadonProbability) turns a mean `m` and a point `x` of a compact `G`-space into the regular probability integrating `h` to `m(g ↦ h(g • x))`. It is equivariant and invariant when `m` is, which gives invariant measures directly from means rather than through Day's theorem.
- **Affine maps on convex sets** — [`IsAffineOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/AffineOn.html#TauCeti.IsAffineOn), with the facts that affine self-maps preserve finite convex combinations and that common fixed-point sets are convex. These, with Birkhoff averages, carry the Markov–Kakutani proof.

### Roadmap coverage

**Layers 1–4 and 6–8 are done**, including the [Haar `L∞` characterization](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/LocallyCompact.html#TauCeti.amenable_iff_exists_lpTop_invariant_of_regular) of Layer 7. The README's "Already in the library" paragraph understates this. **Layer 5 is partial**: all of its theorems and the §5.1 triangle bound are proved, but a search finds neither the §5.1 monotonicity of the finite test in `K` and `ε` nor the §5.3 invariance of Følner families under eventual equality. **Layer 9 is partial.** Markov–Kakutani (§9.2), Day's theorem (§9.4) and the amenable half of §9.6 are done. For §9.1, finite convex combinations, convexity of fixed-point sets and averages are in, though the averages are Birkhoff averages over `i < n`. A search finds nothing for the comparison with `Convexity.IsAffineMap`, the normal-subgroup fixed-point lemma, the solvable fixed-point theorem (§9.3), amenability of solvable groups (§9.5), or invariant measures for solvable actions.

## The frontier

- **The solvable fixed-point theorem (§9.3)** — now unblocked by Markov–Kakutani. It first needs the §9.1 lemma that the points fixed by a normal subgroup form a compact convex `G`-stable set, then a downward induction along the derived series.
- **Solvable groups are amenable (§9.5)** — apply §9.3 to the action of `G` on its means, which is already set up for Day's theorem.
- **Invariant measures for solvable actions (§9.6, second half)** — for a solvable group with no topology acting by homeomorphisms. The orbit-probability route needs a mean, so this likely goes through §9.3 on normalized positive functionals of `C(X, ℝ)`, as the README sketches.
- **Finishing Layer 5 (§§5.1, 5.3)** — monotonicity of the finite test in `K' ⊆ K` and `ε' ≥ ε`, and compatibility of Følner families with eventual equality along a filter.
- **Comparison with Mathlib's convex spaces (§9.1)** — show that `Convexity.IsAffineMap` on a convex subset agrees with the two-point affine condition of Convention 9.
