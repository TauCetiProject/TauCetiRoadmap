<!--tauceti-status:v1 {"roadmap":"AsymptoticSpectra","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3 (compactness, asymptotic rank and subrank); the spectrum of an ordered semiring as its order ring homomorphisms to ℝ (1.1)","state":"partial"},{"id":"Layer 2","remaining":"FinGraph and cohomLE are defined; cohomLE as a Strassen preorder, graph rank/subrank, Shannon capacity, theta and fractional clique cover remain","state":"partial"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"26bce2a2cd5236794048b80c8b634d7a440fad5fbd6e56697dc6cdd1aae43396","roadmap":"AsymptoticSpectra","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: AsymptoticSpectra

This file documents the status of the AsymptoticSpectra roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The abstract theory of Layer 1 now reaches its main theorem: Strassen's duality theorem is proved for every Strassen preorder. Asymptotic rank and subrank (milestone 1.3) have not begun. The graph layer has its carrier and preorder defined but no theorems, and the tensor layer has not started.

### Named results

- **Strassen's duality theorem** — for a Strassen preorder, `a ≲ b` holds in the asymptotic preorder exactly when `φ a ≤ φ b` for every point of the asymptotic spectrum ([`asympLE_iff_forall_mem_asymptoticSpectrum`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Duality.html#TauCeti.asympLE_iff_forall_mem_asymptoticSpectrum)). The hard direction is also available as a separating spectral point ([`exists_mem_asymptoticSpectrum_lt`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Duality.html#TauCeti.exists_mem_asymptoticSpectrum_lt)), and with it the spectrum is never empty ([`asymptoticSpectrum_nonempty`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Duality.html#TauCeti.IsStrassenPreorder.asymptoticSpectrum_nonempty)).
- **Maximal Strassen preorders are total** — by Zorn's lemma every Strassen preorder lies in a maximal one ([`exists_maximal`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/StrassenPreorder.html#TauCeti.IsStrassenPreorder.exists_maximal)). A maximal one compares every pair of elements ([`total_of_maximal`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Extension.html#TauCeti.IsStrassenPreorder.total_of_maximal)) and is its own asymptotic preorder.
- **The asymptotic preorder is a closed Strassen preorder** — the relation `aⁿ ≤ 2^(o(n)) bⁿ` is again a Strassen preorder containing `≤`, and taking it twice gives nothing new ([`isStrassenPreorder_asympLE`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/AsymptoticPreorder.html#TauCeti.isStrassenPreorder_asympLE), [`asympLE_asympLE`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/AsymptoticPreorder.html#TauCeti.asympLE_asympLE)).
- **Strassen's cancellation laws** — in the asymptotic preorder, one can cancel a common summand, cancel a common factor that is not below `0`, and conclude `a ≲ b` from `n·a ≲ n·b + c` holding for every `n` ([`asympLE_cancel`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Cancellation.html#TauCeti.asympLE_cancel)).
- **The one-step extension lemma** — a closed Strassen preorder in which `b` is not below `a` can be enlarged to a Strassen preorder in which `a ≤ b` ([`isStrassenPreorder_extendLE`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Extension.html#TauCeti.isStrassenPreorder_extendLE)).

### Notable definitions and infrastructure

- **Strassen preorders** ([`IsStrassenPreorder`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/StrassenPreorder.html#TauCeti.IsStrassenPreorder)) ask for the semiring laws only up to `a ≤ b ≤ a`, so graphs and tensors can be instances without first passing to isomorphism classes. The [class semiring](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/StrassenPreorder.html#TauCeti.IsStrassenPreorder.Classes) lets proofs use ordinary ordered-semiring algebra.
- **The asymptotic spectrum** ([`asymptoticSpectrum`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.html#TauCeti.asymptoticSpectrum)) is the set of maps to ℝ that preserve addition, multiplication and one and are monotone. Its basic API (values at `0` and at numerals, nonnegativity, powers) is what rank and subrank will be built on.
- **Finite graphs as a semiring** ([`FinGraph`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Graph.html#TauCeti.FinGraph)) has disjoint union as its sum and the strong product as its product. The cohomomorphism relation [`cohomLE`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Graph.html#TauCeti.cohomLE) is known to be a preorder. This is the carrier of Layer 2.

### Roadmap coverage

Layer 1 is partial. Milestone 1.2 is done: the spectrum, duality and nonemptiness. Milestone 1.1 is done except for the second half of the ordered-semiring statement, which identifies the spectrum with order ring homomorphisms to ℝ; a search of the tree finds no such statement. Milestone 1.3 is untouched: the tree holds no abstract rank or subrank, no asymptotic rank or subrank, no gap condition and no compactness of the spectrum. Layer 2 is partial only in the sense that `FinGraph` and `cohomLE` are defined. That `cohomLE` is a Strassen preorder, the rank and subrank of a graph, the Shannon capacity theorem, the theta function's additivity and membership in the spectrum, and the fractional clique cover number are all absent. Layer 3 (tensors) is untouched: there is no `CoordTensor`, restriction preorder, flattening rank or matrix-multiplication tensor.

## The frontier

- **Compactness, asymptotic rank and subrank** (1.3) — define rank and subrank, prove that the spectrum is compact, and identify the asymptotic rank and subrank as the largest and least spectral values via Fekete's lemma. Duality and nonemptiness, the main prerequisites, are now in place.
- **The spectrum of an ordered semiring** (1.1) — show that the spectrum of an Archimedean ordered semiring is its set of order ring homomorphisms to ℝ. The spectrum is now defined, so this is a short addition.
- **Graphs as a Strassen preorder** (2.1) — prove that `cohomLE` on `FinGraph` is a Strassen preorder, compute a graph's rank and subrank as the clique cover number and the independence number, and then obtain the Shannon capacity as an asymptotic subrank. The last step needs 1.3.
- **The theta function as a spectral point** (2.2) — the supplier already gives [multiplicativity of ϑ under the strong product](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/StrongProduct.html#SimpleGraph.lovaszTheta_strongProd) and its value on `C₅`. Additivity under disjoint union and monotonicity for `cohomLE` remain, and they need 2.1's Strassen-preorder instance.
- **Tensors and the exponent ω** (Layer 3) — `CoordTensor`, restriction as a Strassen preorder, flattening ranks as spectral points, and `2 ≤ ω ≤ log₂ 7`. None of it has started.
