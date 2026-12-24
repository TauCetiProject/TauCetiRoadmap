<!--tauceti-status:v1 {"roadmap":"LocallyConvexDuality","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"polar topologies (§0.2), Alaoglu–Bourbaki equicontinuity companions, Mackey topology and Mackey–Arens (§0.5), most of §0.6 on transposes","state":"partial"},{"id":"Layer 1","remaining":"barrels, quasi-barrelled, bornological and ultrabornological classes, Banach disks, Mackey topology of these spaces; only barrelled pieces exist","state":"partial"},{"id":"Layer 2","remaining":"seminorms of L_𝔖, equicontinuity (§2.2), completeness, Grothendieck's theorem, reflexivity, most of Montel, (DF)-spaces","state":"partial"},{"id":"Layer 3","remaining":"§3.1 over 𝕜 with IsFinalLocallyConvex; direct sums, inductive sequences, strict inductive limits, LF-spaces, duals","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"f9e0f2f60be6d81e0fec91dc5df61223ce3b7bd5c834c93eda128f25b62d2341","roadmap":"LocallyConvexDuality","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: LocallyConvexDuality

This file documents the status of the LocallyConvexDuality roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Of the duality layer, the bipolar theorem, Mackey's theorem and the real/complex comparisons are done, and the headline Alaoglu–Bourbaki statement exists. Its centre is still missing: polar topologies and the Mackey–Arens theorem. Layers 1–3 have only scattered pieces, which earlier reports did not record: barrelled-space results, Montel permanence and the final locally convex topology. Layers 4–6 have not started.

### Named results

- **Mackey's theorem on bounded sets** — in a locally convex space, a set is bounded if and only if every continuous linear functional is bounded on it. As a consequence, locally convex topologies with the same dual have the same bounded sets ([`TauCeti.isVonNBounded_iff_forall_strongDual`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/WeakSpace/Bounded.html#TauCeti.isVonNBounded_iff_forall_strongDual), [`TauCeti.isVonNBounded_iff_of_forall_continuous_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/WeakSpace/Bounded.html#TauCeti.isVonNBounded_iff_of_forall_continuous_iff)).
- **The bipolar theorem for a pairing** — for any pairing of `E` and `F`, with `E` carrying `σ(E, F)`, the bipolar of a set is the weakly closed absolutely convex hull of the set with zero added. No separation of the pairing is assumed ([`LinearMap.flip_polar_polar`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Bipolar.html#LinearMap.flip_polar_polar)).
- **The Banach–Alaoglu theorem for topological vector spaces** — in any topological vector space, the polar of a neighbourhood of zero is weak-star compact. This is §0.3's main statement ([`WeakDual.isCompact_polar_of_mem_nhds`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/WeakDual/BanachAlaoglu.html#WeakDual.isCompact_polar_of_mem_nhds)).
- **Polynormable equals locally convex** — a real or complex topological vector space has its topology given by its continuous seminorms exactly when it is locally convex ([`TauCeti.polynormableSpace_iff_locallyConvexSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Polynormable.html#TauCeti.polynormableSpace_iff_locallyConvexSpace)). Local convexity over `𝕜` also agrees with local convexity over `ℝ` ([`TauCeti.locallyConvexSpace_RCLike_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Separation.html#TauCeti.locallyConvexSpace_RCLike_iff)).
- **The weak representation theorem** — every continuous functional for `σ(E, F)` is `x ↦ B x y` for some `y : F` ([`LinearMap.IsWeak.eval_surjective`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/IsWeak.html#LinearMap.IsWeak.eval_surjective)).

### Notable definitions and infrastructure

- **Weak topologies as seminorm topologies** — `σ(E, F)` is given by the seminorms `x ↦ ‖B x y‖` ([`LinearMap.IsWeak.withSeminorms`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/IsWeak.html#LinearMap.IsWeak.withSeminorms)), and its bounded sets are tested one `y` at a time ([`LinearMap.IsWeak.isVonNBounded_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/IsWeak.html#LinearMap.IsWeak.isVonNBounded_iff)). §0.2's polar topologies generalise this.
- **The final locally convex topology** — the finest locally convex real vector topology making a family of linear maps continuous ([`TauCeti.finalLocallyConvexTopology`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/FinalTopology.html#TauCeti.finalLocallyConvexTopology)). It comes with the seminorm criterion and the universal property, which gives §3.1 a starting point. It is stated over real scalars, and the `IsFinalLocallyConvex` predicate of §3.1 is not in the tree.

### Roadmap coverage

**Layer 0 is partial.** §§0.1 and 0.4 are done. In §0.3 the compactness theorem is in the tree, but the equicontinuity companions are not. In §0.6 only the weak-star continuity of transposes ([`WeakDual.continuous_precomp`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/WeakDual/Basic.html#WeakDual.continuous_precomp)) is present. A search found nothing for §0.2 (polar topologies) or §0.5 (the Mackey topology and Mackey–Arens).

**Layers 1–3 are partial, with isolated pieces only:**
- *Layer 1:* a barrelled Hausdorff space embeds in its strong bidual ([`TauCeti.isEmbedding_strongEval`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/DoubleDual.html#TauCeti.isEmbedding_strongEval)), and final locally convex topologies of barrelled real spaces are barrelled ([`TauCeti.FinalLocallyConvexTopology.barrelledSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/FinalTopology.html#TauCeti.FinalLocallyConvexTopology.barrelledSpace)).
- *Layer 2:* on barrelled spaces, bounded sets of maps are equicontinuous and separately continuous bilinear maps are continuous ([`LinearMap.continuous_uncurry_of_barrelledSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Barrelled.html#LinearMap.continuous_uncurry_of_barrelledSpace)); whether its hypotheses match §2.3's first-countable form is not settled here. The Montel property passes to products ([`MontelSpace.pi`](https://taucetiproject.org/docs/TauCeti/Analysis/LocallyConvex/Montel.html#MontelSpace.pi)) and along closed embeddings.
- *Layer 3:* part of §3.1, the final topology described above.

The classes of barrels, quasi-barrelled, bornological and ultrabornological spaces, Banach disks, completeness of operator spaces, reflexivity, (DF)-spaces, direct sums and LF-spaces were searched for and not found. Layers 4–6 are untouched: nothing turned up for the factorization, closed graph and open mapping targets, Schwartz or nuclear spaces, or regularity.

## The frontier

- **Polar topologies (§0.2)** — define the topology of uniform convergence on a family of weakly bounded sets, with its seminorms, Hausdorff criterion and saturation. Then recover the weak and strong dual topologies as special cases. The rest of Layer 0 and much of Layer 2 rest on it.
- **Alaoglu–Bourbaki companions (§0.3)** — equicontinuous sets are exactly the subsets of polars of neighbourhoods; such sets are relatively weak-star compact and strongly bounded; their closed absolutely convex hulls stay equicontinuous.
- **The Mackey–Arens theorem (§0.5)** — define `mackeyTopology` and prove that a topology has a prescribed dual exactly when it lies between the weak and the Mackey topology. Bipolar, Alaoglu and Mackey's theorem are in place; §0.2 is the blocker.
- **Barrels and quasi-barrelled spaces (§§1.1–1.2)** — `IsBarrel`, `barrelledSpace_iff_isBarrel`, and the `QuasiBarrelledSpace` class with its equivalences. The barrelled embedding into the strong bidual already covers one case of §1.2's evaluation statement.
- **Final topologies over `𝕜` (§3.1)** — the `IsFinalLocallyConvex` predicate, `PolynormableSpace 𝕜` for the final topology, and the equicontinuity and quotient statements. This opens the way to direct sums and LF-spaces.
