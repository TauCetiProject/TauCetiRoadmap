<!--tauceti-status:v1 {"roadmap":"QuasiMonteCarloSparseGridsAndTractability","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"face derivatives and variations, the Hlawka–Zaremba identity, Hardy–Krause variation and the Koksma–Hlawka inequality (1.2–1.3)","state":"partial"},{"id":"Layer 2","remaining":"the star-discrepancy bounds of 2.3 for Halton, Hammersley, nets and (t, s)-sequences","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"a096f65e0bd86a5fc0fd190740e5a9674109d1b5a3cba499fa1ff9de6642b387","roadmap":"QuasiMonteCarloSparseGridsAndTractability","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: QuasiMonteCarloSparseGridsAndTractability

This file documents the status of the QuasiMonteCarloSparseGridsAndTractability roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work so far covers the first subsection of each of the first two layers. Layer 1 has local and star discrepancy but none of the Hlawka–Zaremba and Koksma–Hlawka results. Layer 2 has the radical inverse, Halton, Hammersley, nets and sequences, but none of the discrepancy bounds. Layers 3–6 (weighted spaces and lattice rules, tractability, sparse grids) have not begun.

### Named results

- **The van der Corput sequence is a (0, 1)-sequence** — in every base `b ≥ 2`, each block of `b^m` consecutive radical inverses starting at a multiple of `b^m` puts exactly one point in each interval `[a b^{-m}, (a+1) b^{-m})` ([`isTSSequence_vanDerCorput`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/Nets.html#TauCeti.isTSSequence_vanDerCorput)).
- **The star discrepancy is at most one** — `D*(P) ≤ 1` for every indexed family of points, so the `ℝ≥0∞`-valued supremum never takes a junk value ([`starDiscrepancy_le_one`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/Discrepancy.html#TauCeti.NumericalAnalysis.starDiscrepancy_le_one)). The local version, `|Δ_P(x)| ≤ 1` at every corner and for the empty sample too, is [`abs_localDiscrepancy_le_one`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/Discrepancy.html#TauCeti.NumericalAnalysis.abs_localDiscrepancy_le_one).
- **The discrepancy of the midpoint rule** — the `n` midpoints `(2i+1)/(2n)` in one dimension have star discrepancy exactly `1/(2n)`. This is the roadmap's sanity check for 1.1 ([`starDiscrepancy_midpointRule_eq`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/Discrepancy.html#TauCeti.NumericalAnalysis.starDiscrepancy_midpointRule_eq)).

### Notable definitions and infrastructure

- **Local and star discrepancy** — counts are taken over the closed anchored boxes `[0, x]`, and the supremum lies in `ℝ≥0∞`, following the roadmap's conventions ([`starDiscrepancy`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/Discrepancy.html#TauCeti.NumericalAnalysis.starDiscrepancy)). Every error bound in Layers 1–2 will be stated against this quantity.
- **The radical inverse and its digit calculus** — [`radicalInverse`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/Nets.html#TauCeti.radicalInverse) comes with a recursion that strips the last digit. It also comes with the fact that the elementary interval of length `b^{-m}` containing `φ_b(n)` [determines `n` modulo `b^m`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/Nets.html#TauCeti.mod_pow_eq_of_floor_pow_mul_radicalInverse_eq). Together with the Chinese remainder theorem, this residue-class fact is the core of the §2.3 route for Halton and Hammersley.
- **Nets, sequences and the classical point sets** — [`IsNet`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/Nets.html#TauCeti.IsNet) and [`IsTSSequence`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/Nets.html#TauCeti.IsTSSequence) count points with multiplicity in elementary boxes. [`halton`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/Nets.html#TauCeti.halton) and [`hammersley`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/QuasiMonteCarlo/Nets.html#TauCeti.hammersley) use the zero-based primes, and both are shown to lie in `[0, 1)^s`.

### Roadmap coverage

Layer 1 is partial. Subsection 1.1 is done, including the bound `D* ≤ 1` and the midpoint check, but nothing is in place for 1.2–1.3: no face derivatives, smooth or Hardy–Krause variation, Hlawka–Zaremba identity, or Koksma–Hlawka inequality. Layer 2 is partial too. Subsections 2.1 and 2.2 are done, including the `(m, m, s)`-net check, but none of the four star-discrepancy bounds of 2.3 is proved, so the rates of 2.4 are also out of reach. Layers 3, 4, 5 and 6 are untouched: no weighted kernels, lattice rules, information complexity, tractability notions or sparse-grid constructions have landed.

## The frontier

- **Discrepancy bounds for Halton and Hammersley** — `D* ≤ C(s)(log n)^s / n` and `C(s)(log n)^{s−1} / n` are next. The residue-class lemma for the radical inverse is already there. What remains is splitting `[0, x]` into elementary boxes and applying the Chinese remainder theorem across distinct prime bases.
- **Discrepancy bounds for nets and `(t, s)`-sequences** — this uses the same elementary-box decomposition, with each box counted exactly by the net property. The sequence bound then follows by splitting the first `n` points along the base-`b` digits of `n`.
- **The Hlawka–Zaremba identity and Koksma–Hlawka for smooth integrands** — this needs `facePoint`, `faceDerivative` and `smoothVariation` first. The proof then applies the fundamental theorem of calculus coordinate by coordinate on the closed cube.
- **Hardy–Krause variation and the general Koksma–Hlawka inequality** — this needs the Vitali variation over product grids and summation by parts against a refining grid. Until it lands, the §2.4 error rates cannot be assembled.
- **Layer 4 complexity framework** — this is independent of Layers 1–3 and can start in parallel. It covers minimal errors, `ℕ∞`-valued information complexity and the tractability notions, on top of Tau Ceti's existing approximation numbers.
