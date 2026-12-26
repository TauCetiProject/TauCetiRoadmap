<!--tauceti-status:v1 {"roadmap":"GromovHausdorffProkhorov","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.7 GHPSpace.scale and its computation rule (scaling bounds are proved on spaces); the class form tendsto_toGHPSpace_iff of 3.6","state":"partial"},{"id":"Layer 4","remaining":"class-level GHPSpace.totallyBounded, isCompact_preimage_toGHSpace, CompleteSpace and PolishSpace; sequence-level criterion, completeness and separability are proved","state":"partial"},{"id":"Layer 5","remaining":"rooted scaling (5.4); 5.5 rooted complete, second-countable and Polish instances and compact preimages","state":"partial"},{"id":"Layer 6","remaining":"6.3 full-support equivalence tendsto_toGHPSpace_iff_of_support_eq_univ; properness of the forgetful maps in 6.1","state":"partial"},{"id":"Layer 7","remaining":"Borel structure on RootedGHPSpace and continuity of scaling (7.1); tightness criteria of 7.2","state":"partial"}],"readme_sha":"84a67a317d3a52e976c28e635fdf7cd091418b0aa0a182182899c319f7947988","roadmap":"GromovHausdorffProkhorov","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: GromovHausdorffProkhorov

This file documents the status of the GromovHausdorffProkhorov roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the Gromov–Hausdorff–Prokhorov distance is a metric on the class space `GHPSpace`. Every later layer is partial. The compactness criterion and completeness are proved for sequences of spaces but not yet as instances on the class spaces. Scaling exists only as estimates on spaces, and tightness has not begun.

### Named results

- **Separation** — two compact spaces are at distance zero exactly when an isometry of one whole carrier onto the other pushes one measure to the other. The first space needs a finite measure and measurable open sets, and the second must be Borel: [`ghpEDist_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Separation.html#TauCeti.ghpEDist_eq_zero_iff).
- **Convergence in one compact space** — compact metric probability spaces converge exactly when some compact space holds isometric copies of all of them, with the carriers converging in Hausdorff distance and the measures converging weakly: [`tendsto_ghpEDist_zero_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/CommonSpace.html#TauCeti.tendsto_ghpEDist_zero_iff).
- **The compactness criterion** — a sequence of compact metric probability spaces with uniformly bounded diameters and uniform finite covers at each scale has a convergent subsequence. No mass condition is needed: [`exists_subseq_tendsto_ghpEDist_of_uniform_finite_cover`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Compactness.html#TauCeti.exists_subseq_tendsto_ghpEDist_of_uniform_finite_cover). If the carriers lie in a compact set of Gromov–Hausdorff space, [that is enough](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Compactness.html#IsCompact.exists_subseq_tendsto_ghpEDist).
- **Completeness** — every Cauchy sequence of compact metric probability spaces converges to a compact Borel metric probability space: [`exists_tendsto_ghpEDist_of_cauchy`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Compactness.html#TauCeti.exists_tendsto_ghpEDist_of_cauchy).
- **Separability** — finite spaces with rational distances and positive rational weights are dense, so the space of classes is second countable: [`GHPSpace.secondCountableTopology`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Separable.html#TauCeti.GHPSpace.secondCountableTopology).

### Notable definitions and infrastructure

- **The distance** — [`ghpEDist`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Distance.html#TauCeti.ghpEDist) is the infimum over metric couplings of the [cost](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Cost.html#TauCeti.ghpCost): the Hausdorff distance of the whole carriers plus the Lévy–Prokhorov distance of the measures. The rooted distance adds the cross distance of the roots.
- **The class space** — [`GHPSpace`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Space.html#TauCeti.GHPSpace) is the set of measured compact subsets of `ℓ^∞(ℕ, ℝ)` up to measured isometry. Its distance is the distance of any representatives, so every theorem about spaces transfers to classes in one step. It carries its Borel σ-algebra, which makes random spaces possible.
- **The rooted class space** — [`RootedGHPSpace`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/Rooted/Space.html#TauCeti.RootedGHPSpace) is the corresponding quotient for root-preserving measured isometries. It has a metric and a `1`-Lipschitz map to `GHPSpace` that forgets the root. This is the state space that roadmaps on random trees will use.

### Roadmap coverage

Layers 1 and 2 are done.

**Layer 3** is done except two items:
- 3.7: `GHPSpace.scale` and its computation rule do not exist. Both scaling bounds are proved for maps that multiply distances.
- 3.6: the class form `tendsto_toGHPSpace_iff` is not written. The common-space theorem it would restate is proved.

**Layer 4** is partial. Separability (4.3) is done. The criterion of 4.1 and completeness (4.2) are proved for sequences. `GHPSpace.totallyBounded`, `isCompact_preimage_toGHSpace`, `CompleteSpace GHPSpace` and `PolishSpace GHPSpace` are not in the tree.

**Layer 5** has 5.1–5.3 and all of 5.4 except rooted scaling. For 5.5 there is rooted total boundedness and rooted convergence of Cauchy sequences. The rooted complete, second-countable and Polish instances and the compact preimages are missing.

**Layer 6** has 6.1's Lipschitz forgetful maps and all of 6.2. It also has both counterexamples of 6.3. Still missing are the full-support equivalence `tendsto_toGHPSpace_iff_of_support_eq_univ` and the properness of the forgetful maps.

**Layer 7** is partial:
- 7.1 has the Borel structure on `GHPSpace` and continuity of the constructions from measures and roots. It lacks a Borel structure on `RootedGHPSpace` and continuity of scaling.
- 7.3 is done, with [annealed convergence](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovHausdorffProkhorov/SampledDistanceLaw.html#Continuous.tendsto_integral_sampledDistanceLaw) stated for continuously parametrised classes.
- 7.2, tightness, has not begun.

## The frontier

- **The Polish instances on `GHPSpace` (4.1–4.4)** — what remains is to package the sequence-level criterion and completeness as `GHPSpace.totallyBounded`, `isCompact_preimage_toGHSpace` and `CompleteSpace`. `PolishSpace` would then follow, since second countability is in.
- **Scaling on classes (3.7, 5.4)** — `GHPSpace.scale` and `RootedGHPSpace.scale` with their computation rules. The two Lipschitz bounds are already proved for spaces, so most of the remaining work is the definition and the computation rule.
- **The rooted Polish space (5.5)** — this needs the rooted complete, second-countable and Polish instances and `RootedGHPSpace.isCompact_preimage_toGHSpace`, by the routes of Layer 4. The rooted Cauchy and total-boundedness results are in place.
- **Class-level convergence statements (3.6, 6.3)** — `tendsto_toGHPSpace_iff` and the full-support equivalence. The ambient-space theorem and the support-convergence lemmas they rest on are proved.
- **Tightness and rooted measurability (7.1, 7.2)** — this needs a Borel structure on `RootedGHPSpace` and `GHPSpace.isTightMeasureSet_iff`. The tightness criterion waits on the compact preimages of 4.1 and 5.5.
