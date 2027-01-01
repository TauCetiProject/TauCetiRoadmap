<!--tauceti-status:v1 {"roadmap":"FractalGeometry","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.4: Hölder and bi-Lipschitz image bounds, invariance under closure, dimension n for bounded sets with nonempty interior (lower bound)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"5f45ce009bf0a720c04250464745a803be0abdcccac73709b120ccab0b027cf3","roadmap":"FractalGeometry","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: FractalGeometry

This file documents the status of the FractalGeometry roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four of the five layers are done: the iterated function systems, the lower bounds from measures, the self-similar sets and now every named set and both product inequalities. Layer 2 is done except for parts of 2.4. The Hölder image bound, invariance under closure and under bi-Lipschitz maps, and the value `n` for sets with nonempty interior are still missing.

### Named results

- **Hutchinson's theorem** — a finite nonempty family of contractions of a nonempty complete metric space has [exactly one attractor](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Hutchinson.html#TauCeti.IFS.existsUnique_isAttractor). For weights summing to one it also has [exactly one self-similar Borel probability measure](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/SelfSimilarMeasure.html#TauCeti.IFS.existsUnique_isSelfSimilarMeasure).
- **The theorem of Moran and Hutchinson** — under the open set condition, the attractor of a finite similarity system in a finite-dimensional real normed space has positive `s`-dimensional measure. Its Hausdorff dimension and both box-counting dimensions equal the similarity dimension `s` ([`IFS.IsAttractor.dimH_eq_of_openSetCondition`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/Similarity/HausdorffDimension.html#TauCeti.IFS.IsAttractor.dimH_eq_of_openSetCondition)).
- **The dimensions of the named fractals** — the middle-thirds Cantor set has [dimension `log 2 / log 3`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/CantorSet.html#TauCeti.dimH_cantorSet), the Sierpiński triangle [`log 3 / log 2`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/SierpinskiSimplex.html#TauCeti.dimH_sierpinskiTriangle) and the von Koch curve [`log 4 / log 3`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/KochCurve.html#TauCeti.dimH_kochCurve). The Sierpiński simplex on any finite affinely independent family is [also computed](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/SierpinskiSimplex.html#TauCeti.dimH_sierpinskiSimplex), and so are the sets with restricted digits, which include the [Sierpiński carpet](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/DigitRestricted.html#TauCeti.dimH_sierpinskiCarpet) and the Menger sponge.
- **Marstrand's product theorem** — for nonempty σ-compact sets in finite-dimensional real normed spaces, [`dimH A + dimH B ≤ dimH (A × B)`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/Prod.html#IsSigmaCompact.add_dimH_le_dimH_prod). Together with the upper inequality [`dimH (A × B) ≤ dimH A + upperBoxDim B`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/Prod.html#TauCeti.dimH_prod_le) for arbitrary sets, it gives the product dimension exactly when the Hausdorff and upper box-counting dimensions of one factor agree.
- **Frostman's lemma** — a compact set in a finite-dimensional real normed space with `μH[s] K ≠ 0` carries a nonzero finite measure with `μ (closedBall x r) ≤ r^s` ([`exists_frostman_measure`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/Frostman.html#TauCeti.exists_frostman_measure)). With it come the energy criterion and its converse.

### Notable definitions and infrastructure

- **The open set condition** ([`IFS.OpenSetCondition`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/IteratedFunctionSystem/OpenSetCondition.html#TauCeti.IFS.OpenSetCondition)) is the hypothesis every named set verifies with an explicit open set. For the Sierpiński simplex the open set is the set of points whose barycentric coordinates are all positive.
- **Alternative counting schemes** — the least number of sets of diameter at most `ε` that cover a set ([`diamCoverNumber`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CoveringNumbers.html#TauCeti.diamCoverNumber)) and the number of grid cubes meeting it ([`gridCubeCount`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/CoveringNumbers.html#TauCeti.gridCubeCount)). Both dimensions are unchanged when these, packing numbers or external covering numbers replace the covering number, or when the scales run along a geometric sequence. This lets later arguments count whichever way is convenient.
- **Riesz capacity** ([`capacity`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/RieszCapacity.html#TauCeti.capacity)) packages the energy theory. The Hausdorff dimension of a compact set [is its capacitary dimension](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Hausdorff/Capacity.html#TauCeti.dimH_eq_iSup_capacity).

### Roadmap coverage

Layers 1, 3, 4 and 5 are done. Layer 5 has 5.2, 5.4 and 5.5 alongside the Cantor sets and digit-restricted sets. Layer 2 is partial.

- 2.1, 2.2 and 2.3 are done. They include the [logarithmic formula](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/BoxCountingDimension/Equivalent.html#TotallyBounded.upperBoxDim_eq_limsup_ofReal_log_div), the density formula for digit sets with its example of lower dimension `0` and upper dimension `1`, and the [harmonic set](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/BoxCountingDimension/Harmonic.html#TauCeti.upperBoxDim_harmonic) of dimension `1/2` with the failure of countable stability.
- Of 2.4, monotonicity, both union statements and [invariance under isometries](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/BoxCountingDimension.html#Isometry.upperBoxDim_image) are in the tree, along with the bound [`upperBoxDim A ≤ n`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/BoxCountingDimension.html#Bornology.IsBounded.upperBoxDim_le_finrank) for bounded sets in dimension `n`.
- The rest of 2.4 is missing.

## The frontier

- **The Hölder image bound (2.4)** — `upperBoxDim (f '' A) ≤ upperBoxDim A / r` for `f` Hölder of exponent `r` on `A`, and the same bound for the lower dimension. It comes from `N(C · ε^r, f '' A) ≤ N(ε, A)`. Its Lipschitz case and invariance under bi-Lipschitz maps would follow. Only isometry invariance is in the tree now.
- **Invariance under closure (2.4)** — both dimensions of `A` equal those of its closure. No statement of this was found in the tree.
- **Sets with nonempty interior (2.4)** — a bounded set with nonempty interior in a real normed space of dimension `n` has both dimensions `n`. The upper bound is done. The lower bound remains, and the [volumetric lower bound for covering a ball](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/CoveringNumber.html#TauCeti.div_pow_finrank_le_externalCoveringNumber_closedBall) is a likely input.
