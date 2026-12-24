<!--tauceti-status:v1 {"roadmap":"LocallyConvexDuality","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"saturation and equicontinuous-sets statements of §0.2; Mackey topology and Mackey–Arens (§0.5); most of §0.6 on transposes","state":"partial"},{"id":"Layer 1","remaining":"quasi-barrelled, bornological, ultrabornological spaces, Banach disks, Mackey topology of these spaces, most permanence (§§1.2–1.6)","state":"partial"},{"id":"Layer 2","remaining":"seminorms of L_𝔖, precompact convergence, completeness, Grothendieck's theorem, reflexivity classes, Montel strong duals, (DF)-spaces","state":"partial"},{"id":"Layer 3","remaining":"IsFinalLocallyConvex over 𝕜, direct-sum topology, inductive sequences, strict limits, LF-spaces, duals","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"f9e0f2f60be6d81e0fec91dc5df61223ce3b7bd5c834c93eda128f25b62d2341","roadmap":"LocallyConvexDuality","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: LocallyConvexDuality

This file documents the status of the LocallyConvexDuality roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the duality layer is done: the bipolar theorem, polar topologies, Alaoglu–Bourbaki with its equicontinuity companions, and Mackey's theorem. Its last major piece, the Mackey topology and the Mackey–Arens theorem, has not started. In Layers 1–3, barrels (§1.1) are done and there are scattered results on barrelled and Montel spaces and on final topologies. Layers 4–6 have not begun.

### Named results

- **The Alaoglu–Bourbaki theorem** — an equicontinuous family of continuous linear functionals on a topological vector space is relatively weak-star compact ([`WeakDual.isCompact_closure_range_of_equicontinuous`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/WeakDual/BanachAlaoglu.html#WeakDual.isCompact_closure_range_of_equicontinuous)). It builds on the compactness of polars of neighbourhoods of zero ([`WeakDual.isCompact_polar_of_mem_nhds`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/WeakDual/BanachAlaoglu.html#WeakDual.isCompact_polar_of_mem_nhds)).
- **Mackey's theorem on bounded sets** — in a locally convex space, a set is bounded if and only if every continuous linear functional is bounded on it ([`TauCeti.isVonNBounded_iff_forall_strongDual`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/WeakSpace/Bounded.html#TauCeti.isVonNBounded_iff_forall_strongDual)).
- **The bipolar theorem for a pairing** — with `E` carrying `σ(E, F)`, the bipolar of a set is the weakly closed absolutely convex hull of the set with zero added, with no separation hypothesis ([`LinearMap.IsWeak.flip_polar_polar_eq_closedAbsConvexHull_insert_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Bipolar.html#LinearMap.IsWeak.flip_polar_polar_eq_closedAbsConvexHull_insert_zero)).
- **Barrels characterise barrelled spaces** — a real or complex space is barrelled exactly when every barrel is a neighbourhood of zero ([`TauCeti.barrelledSpace_iff_isBarrel`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Barrel.html#TauCeti.barrelledSpace_iff_isBarrel)). A locally convex space is barrelled exactly when the weak-star bounded subsets of its dual are equicontinuous ([`TauCeti.barrelledSpace_iff_equicontinuous_of_isVonNBounded`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Barrel.html#TauCeti.barrelledSpace_iff_equicontinuous_of_isVonNBounded)).
- **Barrelled Montel spaces are reflexive** — evaluation into the strong bidual is an isomorphism ([`MontelSpace.strongBidualEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Reflexive.html#MontelSpace.strongBidualEquiv)), and every Montel space is semi-reflexive. These results are stated without the `ReflexiveSpace` classes of §2.6, which are not in the tree.

### Notable definitions and infrastructure

- **Polar topologies** — the topology of uniform convergence on a family of subsets of the paired space ([`LinearMap.polarTopology`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Polar/Topology.html#LinearMap.polarTopology)). It comes with its seminorms, its Hausdorff criterion, and the weak and strong dual topologies as special cases. It is what §0.5 needs to define the Mackey topology.
- **Equicontinuous sets are subsets of polars** — a family of functionals is equicontinuous exactly when it lies in the polar of a neighbourhood of zero ([`StrongDual.equicontinuous_iff_exists_range_subset_polar`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Polar/Basic.html#StrongDual.equicontinuous_iff_exists_range_subset_polar)).
- **The final locally convex topology** — the finest locally convex real vector topology making a family of linear maps continuous ([`TauCeti.finalLocallyConvexTopology`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/FinalTopology.html#TauCeti.finalLocallyConvexTopology)). It has its universal property.

### Roadmap coverage

**Layer 0 is partial.** §§0.1, 0.3 and 0.4 are done. §0.2 is done except for two statements: invariance under saturation, and the description of a locally convex topology as uniform convergence on equicontinuous sets. §0.5 (the Mackey topology and Mackey–Arens) is untouched. Of §0.6, only weak-star continuity of transposes ([`WeakDual.continuous_precomp`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/WeakDual/Basic.html#WeakDual.continuous_precomp)) is present.

**Layers 1–3 are partial.**
- *Layer 1:* §1.1 is done. §1.6 has only the result that final topologies of barrelled spaces are barrelled. Nothing was found for quasi-barrelled, bornological or ultrabornological spaces, Banach disks, or the Mackey topology of these spaces.
- *Layer 2:* the barrelled-space Banach–Steinhaus consequences are present: bounded sets of maps are equicontinuous, and separately continuous bilinear maps are continuous. So are Montel permanence under products and closed embeddings, and the reflexivity results above. Nothing was found for the seminorms of `L_𝔖` or precompact convergence, completeness, Grothendieck's theorem, the reflexivity classes, the Montel property of the strong dual, or (DF)-spaces.
- *Layer 3:* there is the real final topology of §3.1 and the injectivity of `id − shift` on direct sums ([`DirectSum.id_sub_shiftLinearMap_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/DirectSum/Shift.html#DirectSum.id_sub_shiftLinearMap_injective)). `IsFinalLocallyConvex`, direct-sum topologies, inductive sequences and LF-spaces were searched for and not found.

**Layers 4–6 are untouched.** Nothing turned up for the factorization, closed graph or open mapping theorems, the injective tensor product, nuclear or Schwartz spaces, or regularity.

## The frontier

- **The Mackey–Arens theorem (§0.5)** — define `mackeyTopology` as the polar topology of the weakly compact absolutely convex sets. Then prove that a topology has the prescribed dual exactly when it lies between the weak and the Mackey topology. Its prerequisites are now all in the tree: polar topologies, Alaoglu–Bourbaki, the bipolar theorem and Mackey's theorem.
- **The rest of §0.2** — show that a polar topology does not change under saturation, and that a locally convex topology is the polar topology of the equicontinuous subsets of its dual.
- **Quasi-barrelled and bornological spaces (§§1.2–1.3)** — define the classes and prove their equivalences, including continuity of evaluation into the strong bidual.
- **Spaces of linear maps (§2.1)** — the seminorm description of `L_𝔖(E, F)` and the topology of precompact convergence. These lead to completeness (§2.4) and the (DF)-spaces.
- **Final topologies over `𝕜` and direct sums (§§3.1–3.2)** — the `IsFinalLocallyConvex` predicate and the locally convex direct sum. With the shift lemma, these give §3.3's presentation of an inductive limit as a quotient.
