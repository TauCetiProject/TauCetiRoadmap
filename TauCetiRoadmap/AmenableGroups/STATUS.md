<!--tauceti-status:v1 {"roadmap":"AmenableGroups","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","remaining":"invariant regular probability measures for solvable groups acting by homeomorphisms, with no topology on the group (§9.6, second half)","state":"partial"}],"readme_sha":"9fcc8b902f463f5e346d51099affd44a03580c3929ed7cbca3f50ace15574c50","roadmap":"AmenableGroups","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: AmenableGroups

This file documents the status of the AmenableGroups roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every headline theorem of the roadmap is proved: Følner's theorem, Tarski's alternative, the Haar `L∞` characterization, Day's fixed point theorem, Markov–Kakutani and its solvable form, and the amenability of solvable groups. Layers 1–8 are done. Only one target is open: invariant probability measures for solvable actions, the second half of §9.6.

### Named results

- **Følner's theorem** — [`amenable_iff_hasFoelnerSets`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/DiscreteFoelner.html#TauCeti.amenable_iff_hasFoelnerSets): a discrete group is amenable exactly when it has Følner sets. For a finitely generated group the test [need only be run on the generators](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/DiscreteFoelner.html#TauCeti.amenable_iff_exists_finset_of_closure_finset_eq_top).
- **Tarski's alternative** — [`amenable_iff_not_paradoxical_univ`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/Tarski.html#TauCeti.amenable_iff_not_paradoxical_univ): a discrete group is amenable exactly when its left regular action is not paradoxical, with no countability assumption. Its paradoxical side rests on [free groups of rank at least two not being amenable](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/FreeGroup.html#TauCeti.not_amenable_freeGroup).
- **Day's fixed point theorem** — [`amenable_iff_forall_exists_smul_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/Barycenter.html#TauCeti.amenable_iff_forall_exists_smul_eq): a topological group is amenable exactly when every jointly continuous affine action on a nonempty compact convex subset of a Hausdorff locally convex space has a fixed point.
- **The Markov–Kakutani theorem** — [`exists_forall_isFixedPt_of_commute`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MarkovKakutani.html#IsCompact.exists_forall_isFixedPt_of_commute): pairwise commuting continuous affine self-maps of a nonempty compact convex set in a Hausdorff real topological vector space have a common fixed point, without local convexity. Its [solvable form](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MarkovKakutani.html#TauCeti.exists_forall_smul_eq_of_isSolvable) gives a fixed point for any solvable group acting by continuous affine maps, with no topology on the group.
- **Solvable groups are amenable** — [`Amenable.of_isSolvable`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/Solvable.html#TauCeti.Amenable.of_isSolvable): an instance, for every group topology, obtained by applying the solvable fixed point theorem to the action on means.

### Notable definitions and infrastructure

- **Means on `UCB(G)` as a compact convex `G`-space** — [amenability](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/Basic.html#TauCeti.Amenable) is defined by invariant means, and the means form a [weak-* compact](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/WeakStar.html#TauCeti.Mean.instCompactSpace) convex set. Its fixed points under the action of `G` are [exactly the invariant means](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/FixedPoint.html#TauCeti.Mean.isLeftInvariant_iff_forall_smul_eq). Day's theorem and the amenability of solvable groups both act on this space.
- **Orbit probabilities** — [`Mean.orbitRadonProbability`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/InvariantMeasure.html#TauCeti.Mean.orbitRadonProbability) turns a mean and a point of a compact `G`-space into a regular probability measure, which is invariant when the mean is. This gives [invariant measures for amenable actions](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/InvariantMeasure.html#TauCeti.exists_regular_smulInvariantMeasure_of_amenable) directly.
- **Affine maps and Mathlib's convex spaces** — the two-point notion [`IsAffineOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/AffineOn.html#TauCeti.IsAffineOn) carries the fixed-point proofs. It is now matched with Mathlib's: a map between convex spaces is [affine exactly when it preserves two-point combinations](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/ConvexSpace/AffineMap.html#Convexity.isAffineMap_iff_map_convexCombPair).

### Roadmap coverage

**Layers 1–8 are done.** That includes the [Haar `L∞` characterization](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/LocallyCompact.html#TauCeti.amenable_iff_exists_lpTop_invariant_of_regular) of Layer 7. Layer 5 is now complete with the §5.1 [monotonicity of the finite test](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/Foelner.html#TauCeti.forall_card_smul_symmDiff_lt_mono) and the §5.3 [eventual-equality lemma](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/Foelner/Basic.html#Filter.EventuallyEq.isFoelner_iff). **Layer 9 is partial.** Sections 9.1–9.5 are done, and so is the amenable half of §9.6.
- In §9.1, the averages are Birkhoff averages over `i < n`.
- The normal-subgroup step appears as a [lemma for a subgroup normalizing another](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MarkovKakutani.html#TauCeti.nonempty_fixedPoints_of_commutator_le).

A search finds no invariant-measure theorem for solvable groups acting by homeomorphisms. The README's "Already in the library" paragraph understates all of this.

## The frontier

- **Invariant measures for solvable actions (§9.6, second half)** — `exists_regular_smulInvariantMeasure_of_isSolvable` is the one remaining target. It should be a short corollary. Give `G` the discrete topology. There it is amenable by the solvable instance, and an action by homeomorphisms is jointly continuous. The [amenable invariant-measure theorem](https://taucetiproject.org/docs/TauCeti/GroupTheory/Amenable/InvariantMeasure.html#TauCeti.exists_regular_smulInvariantMeasure_of_amenable) then applies. The README's alternative is to apply the solvable fixed point theorem to normalized positive functionals on `C(X, ℝ)`.
