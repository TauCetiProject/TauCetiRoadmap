<!--tauceti-status:v1 {"roadmap":"AsymptoticSpectra","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1: the spectrum of an Archimedean ordered semiring is its set of order ring homomorphisms to ℝ","state":"partial"},{"id":"Layer 2","remaining":"2.1 (cohomLE as a Strassen preorder, graph rank/subrank, Shannon capacity) and 2.4 (McEliece–Posner)","state":"partial"},{"id":"Layer 3","remaining":"2^ω as the asymptotic rank of ⟨2,2,2⟩ (3.3); ofHolor and tensorRank_ofHolor (3.1)","state":"partial"}],"readme_sha":"b6cef739913ed10173a900ab70139ee900bcb042a0b93081c608a6d2273226a2","roadmap":"AsymptoticSpectra","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: AsymptoticSpectra

This file documents the status of the AsymptoticSpectra roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The abstract theory of Layer 1 is done: the duality theorem, and the compactness and extreme-value results for asymptotic rank and subrank. Only the ordered-semiring example of 1.1 is missing. The tensor layer lacks only the comparison with holors and `2^ω` as an asymptotic rank. The graph layer now has the theta function and the fractional clique cover number as spectral points. It does not yet have graphs as a Strassen preorder, the Shannon capacity theorem or McEliece and Posner's theorem.

### Named results

- **Strassen's duality theorem**: for a Strassen preorder, `a ≲ b` holds asymptotically exactly when `φ a ≤ φ b` for every point of the asymptotic spectrum ([`asympLE_iff_forall_mem_asymptoticSpectrum`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Duality.html#TauCeti.asympLE_iff_forall_mem_asymptoticSpectrum)).
- **Asymptotic rank and subrank as extreme spectral values**: the spectrum is compact. For `a ≥ 1` the asymptotic rank `lim R(aⁿ)^(1/n)` is the largest value at `a` of a spectral point ([`isGreatest_asympRank`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Rank.html#TauCeti.isGreatest_asympRank)). For gapped `a ≥ 1` the asymptotic subrank is the least such value ([`isLeast_asympSubrank`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Rank.html#TauCeti.isLeast_asympSubrank)).
- **The Lovász theta function is a spectral point of graphs** (Zuiddam): ϑ is additive under disjoint union, multiplicative under the strong product, monotone under cohomomorphisms and `1` on one vertex ([`lovaszTheta_mem_asymptoticSpectrum`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/LovaszTheta.html#TauCeti.lovaszTheta_mem_asymptoticSpectrum)).
- **The fractional clique cover number is a spectral point of graphs** (Zuiddam): proved through linear-programming duality between fractional clique covers and fractional cliques ([`fractionalChromaticNumber_compl_mem_asymptoticSpectrum`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/FractionalCliqueCover.html#TauCeti.fractionalChromaticNumber_compl_mem_asymptoticSpectrum)).
- **Flattening ranks are spectral points of tensors** (Strassen): over a field, the flattening rank at any proper nonempty set of parties is a spectral point ([`flatRank_mem_asymptoticSpectrum`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Flattening/AsymptoticSpectrum.html#TauCeti.CoordTensor.flatRank_mem_asymptoticSpectrum)). For matrices it is the only one ([`asymptoticSpectrum_restrictLE_eq_singleton`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/Flattening/AsymptoticSpectrum.html#TauCeti.CoordTensor.asymptoticSpectrum_restrictLE_eq_singleton)).

### Notable definitions and infrastructure

- **Strassen preorders** ([`IsStrassenPreorder`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/StrassenPreorder.html#TauCeti.IsStrassenPreorder)) require the semiring laws only up to `a ≤ b ≤ a`. This lets graphs and tensors be instances without quotients.
- **Restriction of tensors as a Strassen preorder** ([`isStrassenPreorder_restrictLE`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/StrassenPreorder.html#TauCeti.CoordTensor.isStrassenPreorder_restrictLE)). It holds with at least two parties over any semifield, and its rank is tensor rank. Every abstract result of Layer 1 therefore applies to tensors.
- **Fekete's lemma for supermultiplicative sequences** ([`iSup_pos_and_tendsto_rpow_inv_of_supermultiplicative`](https://taucetiproject.org/docs/TauCeti/Analysis/Subadditive.html#TauCeti.iSup_pos_and_tendsto_rpow_inv_of_supermultiplicative)) gives the subrank limit. It has also been used for return probabilities of random walks.

### Roadmap coverage

**Layer 1 is partial, by one statement.** Milestones 1.2 and 1.3 are done. Milestone 1.1 is done except for `isStrassenPreorder_le_and_asymptoticSpectrum_eq`, the identification of the spectrum of an Archimedean ordered semiring with its order ring homomorphisms to ℝ. No declaration in the tree states it. **Layer 2 is partial.** Milestone 2.2 is done. In 2.3, both spectral membership and the duality statement `fracCliqueCover_spec` are done, the latter in the form of strong duality for fractional cliques ([`exists_isFractionalClique_sum_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional/Clique.html#SimpleGraph.exists_isFractionalClique_sum_eq)). Two milestones are untouched:
- 2.1 apart from the carrier [`FinGraph`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Graph.html#TauCeti.FinGraph) and the [cohomomorphism preorder](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Graph.html#TauCeti.cohomLE): no Strassen-preorder instance, no graph rank or subrank, no Shannon capacity theorem;
- 2.4.

**Layer 3 is partial.** Milestone 3.2 is done. Milestone 3.1 is done except for `ofHolor` and `tensorRank_ofHolor`, which are absent from the tree. Milestone 3.3 has Strassen's `R(⟨2,2,2⟩) ≤ 7` and the bounds [`2 ≤ ω`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/MatMulExponent.html#TauCeti.CoordTensor.two_le_matMulExponent) and [`ω ≤ log₂ 7`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CoordTensor/MatMulExponent.html#TauCeti.CoordTensor.matMulExponent_le_logb_two_seven). What it lacks is that `2^ω` is the asymptotic rank of `⟨2, 2, 2⟩`.

## The frontier

- **`2^ω` as an asymptotic rank** (3.3): show that the asymptotic rank of `⟨2, 2, 2⟩` is `2^ω`, so that by [`isGreatest_asympRank`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Rank.html#TauCeti.isGreatest_asympRank) it is the largest spectral value there. The milestone 1.3 prerequisite is now in place.
- **Graphs as a Strassen preorder** (2.1): prove that `cohomLE` on `FinGraph` is a Strassen preorder, and identify a graph's rank with its clique cover number and its subrank with its independence number.
- **The Shannon capacity theorem** (2.1): once that instance exists, show that the asymptotic subrank is the Shannon capacity and so, by [`isLeast_asympSubrank`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Rank.html#TauCeti.isLeast_asympSubrank), the least spectral value.
- **McEliece and Posner** (2.4): show that the asymptotic rank of a graph is its fractional clique cover number. This needs 2.1 and the greedy covering bound from ApproximationGuarantees.
- **The remaining small statements**: the spectrum of an Archimedean ordered semiring as its order ring homomorphisms to ℝ (1.1), and `ofHolor` with `tensorRank_ofHolor = Holor.cprank` (3.1).
