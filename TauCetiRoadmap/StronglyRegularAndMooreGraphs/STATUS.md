<!--tauceti-status:v1 {"roadmap":"StronglyRegularAndMooreGraphs","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the conference-or-integral dichotomy (1.4), Seidel's absolute bound (1.5), and the explicit 2f√Δ, 2g√Δ multiplicity formulas of 1.3","state":"partial"},{"id":"Layer 2","remaining":"the friendship theorem in windmill form (2.1)","state":"untouched"},{"id":"Layer 3","remaining":"girth Moore bound (3.2), equality characterisation (3.3), diameter-two Moore graphs are SRG (3.4), Hoffman–Singleton (3.5)","state":"partial"}],"readme_sha":"6a3fec5dc32c29d7cecb29077ec8c13594921e909f679a5a7691d5fc73e3f3d4","roadmap":"StronglyRegularAndMooreGraphs","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: StronglyRegularAndMooreGraphs

This file documents the status of the StronglyRegularAndMooreGraphs roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The spectral core of Layer 1 is in place: the three eigenvalues of a strongly regular graph, the simplicity of the degree, the two linear relations on the other multiplicities, and the Frame quotient. Layer 3 has its first theorem, the Moore bound for the diameter. The rationality dichotomy, the absolute bound, the friendship theorem (Layer 2) and everything about the graphs attaining the Moore bound have not begun.

### Named results

- **The spectrum of a strongly regular graph** — a strongly regular graph that is neither complete nor edgeless has exactly the eigenvalues `k`, `r` and `s`, where `r > s` are the roots of `x² − (λ − μ)x − (k − μ)`; with `μ > 0` also `r < k` ([`SimpleGraph.IsSRGWith.spectrum_adjMatrix`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Spectrum.html#SimpleGraph.IsSRGWith.spectrum_adjMatrix), [`SimpleGraph.IsSRGWith.srgEigenvalueR_lt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Spectrum.html#SimpleGraph.IsSRGWith.srgEigenvalueR_lt)).
- **The factored strongly regular equation** — `(A − rI)(A − sI) = μJ` for the real adjacency matrix, the identity from which the spectrum is read off ([`SimpleGraph.IsSRGWith.adjMatrix_sub_srgEigenvalueR_mul_sub_srgEigenvalueS`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Spectrum.html#SimpleGraph.IsSRGWith.adjMatrix_sub_srgEigenvalueR_mul_sub_srgEigenvalueS)).
- **Multiplicity of the degree in a regular graph** — the eigenvalue `k` of a `k`-regular graph has multiplicity equal to the number of connected components, so it is simple for a noncomplete strongly regular graph with `μ > 0` ([`SimpleGraph.IsRegularOfDegree.adjEigenMultiplicity_eq_card_connectedComponent`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Multiplicity.html#SimpleGraph.IsRegularOfDegree.adjEigenMultiplicity_eq_card_connectedComponent)).
- **The Frame quotient** — the multiplicities `f`, `g` of `r`, `s` satisfy `f g (r − s)² = n k (n − 1 − k)`, alongside `f + g = n − 1` and `k + fr + gs = 0` ([`SimpleGraph.IsSRGWith.frame_quotient`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Multiplicity.html#SimpleGraph.IsSRGWith.frame_quotient)).
- **The Moore bound for the diameter** — a connected graph of diameter `D` with all degrees at most `k` has at most `1 + k ∑_(i < D) (k − 1)^i` vertices ([`SimpleGraph.Connected.card_le_mooreBound`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MooreBound.html#SimpleGraph.Connected.card_le_mooreBound)).

### Notable definitions and infrastructure

- **The restricted eigenvalues** [`TauCeti.srgEigenvalueR`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Spectrum.html#TauCeti.srgEigenvalueR) and [`TauCeti.srgEigenvalueS`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Spectrum.html#TauCeti.srgEigenvalueS), defined from `(k, λ, μ)` through [`TauCeti.srgDiscriminant`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StronglyRegular/Spectrum.html#TauCeti.srgDiscriminant), with their sum, product and difference: these are the quantities every later integrality argument manipulates.
- **Adjacency eigenvalue multiplicity** [`SimpleGraph.adjEigenMultiplicity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Multiplicity.html#SimpleGraph.adjEigenMultiplicity), the eigenspace dimension, tied to the count of entries in the sorted eigenvalue list; it is what turns spectral identities into counting constraints on parameters.
- **Moore numbers** [`TauCeti.mooreBound`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/MooreBound.html#TauCeti.mooreBound), with its small-parameter values (`k² + 1` at diameter two, `2d + 1` for `k = 2`) and a per-vertex ball bound that the girth and equality arguments can reuse.

### Roadmap coverage

**Layer 1** is partial. 1.2 (the spectrum) is done. 1.3 is done in substance: simplicity of `k`, `f + g = n − 1`, the trace relation `k + fr + gs = 0` and the Frame quotient are proved, but the explicit `2f√Δ`, `2g√Δ` formulas are not stated in that form. 1.4 (conference graph or integral eigenvalues) and 1.5 (Seidel's absolute bound) are untouched; the 1.1 remark on imprimitive graphs is not a formal target. **Layer 2** (the friendship theorem) is untouched. **Layer 3** is partial: 3.1 (the Moore bound for the diameter) is done; 3.2 to 3.5, from the girth bound to the Hoffman–Singleton theorem, are untouched.

## The frontier

- **Conference graph or integral eigenvalues (1.4)** — state the multiplicity formula `(f − g)√Δ = −(2k + (n − 1)(λ − μ))`, which is algebra on the two landed multiplicity identities, then split on `f = g` and use the irrationality of square roots of non-squares.
- **The friendship theorem (Layer 2)** — the regular case reduces to `IsSRGWith (k² − k + 1) k 1 1`, where the 1.3 relations now available force `k = 2`; the remaining work is the degree-equality and walk-counting argument and the windmill description.
- **The Moore bound for the girth and its equality case (3.2, 3.3)** — the girth bound is a counting argument parallel to 3.1, and the characterisation of graphs attaining `mooreBound k D` needs both 3.1 and 3.2.
- **The Hoffman–Singleton theorem (3.5)** — needs 1.4 and the diameter-two step 3.4; the divisibility argument giving `k ∈ {2, 3, 7, 57}` is short once those are in place.
- **Seidel's absolute bound (1.5)** — the longest remaining argument, through the projection onto an eigenspace and a two-distance-set dimension count; it depends only on 1.2 and 1.3, which have landed.
