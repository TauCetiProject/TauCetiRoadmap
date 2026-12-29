<!--tauceti-status:v1 {"roadmap":"SplinesAndMultiresolution","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the function form of Curry–Schoenberg (§3.2): B-splines restricted to [a, b] as a basis of splines as functions","state":"partial"},{"id":"Layer 4","remaining":"completeSpline_error_le_two as stated, a direct corollary of the proved Hall–Meyer bound","state":"partial"},{"id":"Layer 5","remaining":"§5.3 the mother wavelet and its orthonormal translates; §5.4 the wavelet Hilbert bases of L²(ℝ)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"42d8d683a7fc33610616b08ec4e96114e5d73406e17e7f3905ee13fb69d90eea","roadmap":"SplinesAndMultiresolution","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: SplinesAndMultiresolution

This file documents the status of the SplinesAndMultiresolution roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The univariate spline theory is essentially complete. Divided differences and B-splines (Layers 1–2) are done. Spline spaces and cubic splines (Layers 3–4) have all their theorems and lack only one corollary each. Multiresolution analysis (Layer 5) is partial, with its definition and the refinement mask but no wavelet yet. Daubechies wavelets and n-term approximation (Layers 6–7) have not begun.

### Named results

- **The Curry–Schoenberg theorem** — on an extended partition with strictly increasing breakpoints and multiplicities `mᵢ ≤ n + 1`, the polynomial pieces of the `n + 1 + ∑ mᵢ` B-splines of degree `n` form a basis of the spline space ([`curry_schoenberg`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/CurrySchoenberg.html#TauCeti.curry_schoenberg)).
- **The Schoenberg–Whitney theorem** — at strictly increasing sites, the B-spline collocation matrix is invertible exactly when every diagonal value `N_{r,k}(τ_r)` is nonzero. Spline interpolation is then uniquely solvable ([`det_bSpline_collocation_ne_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/TotalPositivity.html#TauCeti.det_bSpline_collocation_ne_zero_iff), [`forall_existsUnique_sum_mul_bSpline_eq_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/TotalPositivity.html#TauCeti.forall_existsUnique_sum_mul_bSpline_eq_iff)).
- **The error bounds of Hall and Meyer** — the complete cubic interpolant of a `C⁴` function with `|f⁽⁴⁾| ≤ L` has error at most `c_k L h^{4−k}` with `c = 5/384, 1/24, 3/8`, and the first two constants are optimal ([`completeSpline_error_le_hallMeyer`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/HallMeyer/Basic.html#TauCeti.completeSpline_error_le_hallMeyer), [`hallMeyerConst_sharp`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/HallMeyer/Sharp.html#TauCeti.hallMeyerConst_sharp)).
- **The mean value theorem for divided differences** — on nondecreasing nodes, possibly repeated, `[x₀, …, xₙ] f = f⁽ⁿ⁾(ξ)/n!` for some `ξ ∈ [x₀, xₙ]` ([`exists_dividedDifference_eq_iteratedDeriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/DividedDifference/MeanValue.html#TauCeti.exists_dividedDifference_eq_iteratedDeriv)).
- **Minimum curvature of interpolating cubic splines** — under the natural, periodic or complete end condition, an interpolating cubic spline has bending energy at most that of any interpolated `f ∈ K²`. The proof goes through Holladay's identity ([`bendingEnergy_cubicSpline_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/Holladay.html#TauCeti.bendingEnergy_cubicSpline_le)).

### Notable definitions and infrastructure

- **The divided difference with repeated nodes** ([`dividedDifference`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/DividedDifference/Basic.html#TauCeti.dividedDifference)) is total and recursive. It is now also continuous in the nodes, which is what lets identities pass from distinct nodes to repeated ones.
- **The spline space with multiplicities** ([`splineSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Space.html#TauCeti.splineSpace)) is a space of tuples of polynomial pieces. Its dimension count and the B-spline pieces on an [extended partition](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/CurrySchoenberg.html#TauCeti.IsExtendedPartition) together give Curry–Schoenberg.
- **Orthonormal multiresolution analyses** ([`IsOrthonormalMRA`](https://taucetiproject.org/docs/TauCeti/Analysis/Wavelet/Multiresolution.html#TauCeti.IsOrthonormalMRA)) of `L²(ℝ)` are built on the wavelet atoms `2^{j/2} g(2^j · − k)`. Each comes with its [refinement mask](https://taucetiproject.org/docs/TauCeti/Analysis/Wavelet/Multiresolution.html#TauCeti.exists_refinementMask), which satisfies the orthogonality relations and is finite for compactly supported scaling functions. This is the input that the mother wavelet and Daubechies' construction need.

### Roadmap coverage

- **Layers 1 and 2 are done.** This includes the mean value theorem and continuity in the nodes, which closed out §1.3.
- **Layer 3** is done except for the function form of Curry–Schoenberg in §3.2, where the B-splines restricted to `[a, b]` form a basis of splines as functions. A search of the tree finds no statement of it.
- **Layer 4** is done except for the separate bound with constant two (`completeSpline_error_le_two`), which is not in the tree. It follows directly from the Hall–Meyer bound, since those constants are below two and `(K + K⁻¹)/2 ≤ K` when `K ≥ 1`.
- **Layer 5** is partial. §§5.1–5.2 are done. Nothing in the tree realises the mother wavelet (§5.3) or the wavelet Hilbert bases (§5.4).
- **Layers 6 and 7** are untouched. The tree has no Daubechies masks, no Temlyakov property and no n-term sets.

## The frontier

- **Mother wavelet (§5.3)** — define `ψ = ∑ (−1)ⁿ h_{1−n} φ(2 · − n)` from the refinement mask and prove that its integer translates are an orthonormal basis of `V₁ ⊖ V₀`. The mask and its orthogonality relations are already in place.
- **Wavelet bases (§5.4)** — the Hilbert bases `{ψ_{j,k}}` of `L²(ℝ)` and the level-`j₀` bases mixing `φ_{j₀,k}` and `ψ_{j,k}`. These need §5.3.
- **Two small corollaries** — the constant-two error bound of §4.3 and the function form of Curry–Schoenberg of §3.2. Each is a short deduction from results already proved: the Hall–Meyer bound, and `curry_schoenberg` with the partition of unity.
- **Layer 7 setting** — Temlyakov's property, n-term sets and the coefficient quasi-norm, then Jackson's and Bernstein's inequalities. This layer does not depend on Layers 1–6, but §7.4 consumes the discrete Hardy inequalities of ApproximationSpaces.
- **Daubechies masks (§6.1)** — existence of masks of every order `N`. This needs the spectral factorization of `P_N` by Riesz's lemma, and the rest of Layer 6 also waits on Layer 5.
