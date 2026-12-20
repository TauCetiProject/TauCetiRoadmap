<!--tauceti-status:v1 {"roadmap":"SplinesAndMultiresolution","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: the mean value theorem and continuity of divided differences in the nodes","state":"partial"},{"id":"Layer 2","remaining":"smoothness at multiple knots, the Peano kernel, Marsden's identity, de Boor–Fix functionals","state":"partial"},{"id":"Layer 3","remaining":"the Curry–Schoenberg basis theorem and Schoenberg–Whitney","state":"partial"},{"id":"Layer 4","remaining":"existence and uniqueness of the interpolating cubic spline; §4.3 error bounds and Hall–Meyer constants","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"42d8d683a7fc33610616b08ec4e96114e5d73406e17e7f3905ee13fb69d90eea","roadmap":"SplinesAndMultiresolution","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: SplinesAndMultiresolution

This file documents the status of the SplinesAndMultiresolution roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The four spline layers are all under way and none is finished. Each has its main definitions and at least one headline theorem: the B-spline as a divided difference, the dimension of spline spaces, and Holladay's minimum-curvature theorem. The multiresolution, Daubechies and n-term approximation layers (5–7) have not begun.

### Named results

- **Minimum curvature of interpolating cubic splines** — under the end conditions, a cubic spline interpolating a function `f` of class `K²` has bending energy `∫ s''²` at most `∫ f''²`. The proof goes through **Holladay's identity** for `∫ (f'' − s'')²` ([`bendingEnergy_cubicSpline_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/Holladay.html#TauCeti.bendingEnergy_cubicSpline_le), [`bendingEnergy_sub_cubicSpline`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/Holladay.html#TauCeti.bendingEnergy_sub_cubicSpline)).
- **The B-spline as a divided difference** — for a nondecreasing knot sequence, `N_{i,k}(x) = (t_{i+k+1} − tᵢ) [tᵢ, …, t_{i+k+1}] (· − x)₊^k` at every `x`, knots included. This connects the Cox–de Boor definition to the classical one ([`bSpline_eq_dividedDifference`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/DividedDifference.html#TauCeti.bSpline_eq_dividedDifference)).
- **Dimension of a spline space** — splines of degree `n` with multiplicities `mᵢ ≤ n + 1` at the interior breakpoints form a space of dimension `n + 1 + ∑ mᵢ` ([`finrank_splineSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Space.html#TauCeti.finrank_splineSpace)).
- **Leibniz's rule for divided differences** — on nondecreasing nodes, `[x₀, …, xₙ](fg) = ∑ₖ [x₀, …, xₖ] f · [xₖ, …, xₙ] g` for `f, g` of class `Cⁿ` at the nodes ([`dividedDifference_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/DividedDifference/Leibniz.html#TauCeti.dividedDifference_mul)).
- **Partition of unity for B-splines** — on `[t k, t n)` the B-splines of degree `k` with indices below `n` sum to one ([`sum_bSpline_eq_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Basic.html#TauCeti.sum_bSpline_eq_one)).

### Notable definitions and infrastructure

- **The divided difference with repeated nodes** ([`dividedDifference`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/DividedDifference/Basic.html#TauCeti.dividedDifference)) is defined recursively and is total. When the first and last nodes agree it takes the value `f⁽ⁿ⁾(x₀)/n!`. Because it handles repeated nodes, the divided-difference form of the B-spline can hold at the knots as well.
- **The polynomial pieces of a B-spline** ([`bSplinePoly`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Basic.html#TauCeti.bSplinePoly)) run the Cox–de Boor recurrence with polynomial coefficients. They are the bridge to the spline space, which is built from polynomial pieces, and the Curry–Schoenberg theorem needs them.
- **The spline space** ([`splineSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Space.html#TauCeti.splineSpace)) consists of tuples of polynomial pieces whose jumps are divisible by `(X − x_{i+1})^{n+1−mᵢ}`. It comes with a linear equivalence to the first piece together with the jump quotients ([`splineSpaceEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Space.html#TauCeti.splineSpaceEquiv)), which is where the dimension count comes from.

### Roadmap coverage

- **Layer 1** is partial. §§1.1–1.2 are done, and so are the polynomial case and Leibniz's rule from §1.3. The mean value theorem and continuity in the nodes are open.
- **Layer 2** is partial. Done:
  - the recurrence, the polynomial pieces, support and positivity;
  - the divided-difference form and the derivative from §2.3;
  - the partition of unity.

  Open: smoothness at multiple knots, the Peano kernel, Marsden's identity and the de Boor–Fix functionals. Beyond the roadmap's list, Boehm's knot insertion is also proved ([`bSpline_eq_boehm`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.bSpline_eq_boehm)).
- **Layer 3** is partial. §3.1 (the space and its dimension) is done. Curry–Schoenberg and Schoenberg–Whitney are open.
- **Layer 4** is partial. From §4.1 the definitions (cubic splines, `K²`, bending energy, end conditions) are done, but existence and uniqueness of the interpolant are not. §4.2 is done. §4.3, the error bounds with the Hall–Meyer constants, is untouched.
- **Layers 5–7** are untouched. A search of the tree finds nothing on multiresolution analyses, wavelets, Daubechies masks or n-term approximation.

## The frontier

- **Existence and uniqueness of interpolating cubic splines (§4.1)** — the definitions and end conditions are in place. The roadmap takes uniqueness from the minimum-curvature theorem, which has now landed. What remains is existence for every end condition and uniqueness on `[x₀, xₙ]`. These results are also what the error bounds of §4.3 are stated for.
- **Marsden's identity and the de Boor–Fix functionals (§2.4)** — these build on the partition of unity and the polynomial pieces. The dual functionals give linear independence for the Curry–Schoenberg theorem. Its other ingredient, the dimension of the spline space, is now done.
- **Continuity in the nodes and the mean value theorem (§1.3)** — both are open. The roadmap's route to the mean value theorem uses Rolle's theorem with multiplicities from RungePhenomenonAndLebesgueConstants §1.1. The Peano kernel of §2.3 passes from distinct to repeated knots through the continuity result.
- **Smoothness at multiple knots (§2.2)** — a B-spline is `C^{k−μ}` at a knot of multiplicity `μ ≤ k`. Away from the knots, the derivative formula now holds.
- **Layer 7 setting** — this layer does not depend on Layers 1–6. It can start from unconditional bases and the discrete Hardy inequalities of ApproximationSpaces.
