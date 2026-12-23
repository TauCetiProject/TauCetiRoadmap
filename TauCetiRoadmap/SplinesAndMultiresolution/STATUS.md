<!--tauceti-status:v1 {"roadmap":"SplinesAndMultiresolution","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: the mean value theorem and continuity of divided differences in the nodes","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the extended partition, the Curry–Schoenberg basis theorem and Schoenberg–Whitney","state":"partial"},{"id":"Layer 4","remaining":"§4.3: error bounds of complete spline interpolation, the Hall–Meyer constants and their sharpness","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"42d8d683a7fc33610616b08ec4e96114e5d73406e17e7f3905ee13fb69d90eea","roadmap":"SplinesAndMultiresolution","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: SplinesAndMultiresolution

This file documents the status of the SplinesAndMultiresolution roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The B-spline layer (Layer 2) is done. Divided differences, spline spaces and cubic splines (Layers 1, 3 and 4) are partial, and each still lacks one or two major theorems: the mean value theorem, Curry–Schoenberg and Schoenberg–Whitney, and the error bounds. Multiresolution analysis, Daubechies wavelets and n-term approximation (Layers 5–7) have not begun.

### Named results

- **Existence and uniqueness of interpolating cubic splines** — on at least two increasing breakpoints, any data and the natural, periodic or complete end condition determine exactly one interpolating cubic spline on `[x₀, xₙ]` ([`existsUnique_cubicSpline`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/Existence.html#TauCeti.existsUnique_cubicSpline)).
- **Minimum curvature of interpolating cubic splines** — under the end conditions, a cubic spline interpolating `f ∈ K²` has bending energy `∫ s''²` at most `∫ f''²`. The proof goes through Holladay's identity ([`bendingEnergy_cubicSpline_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/Holladay.html#TauCeti.bendingEnergy_cubicSpline_le), [`bendingEnergy_sub_cubicSpline`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Cubic/Holladay.html#TauCeti.bendingEnergy_sub_cubicSpline)).
- **Marsden's identity and de Boor–Fix duality** — `(y − x)^k = ∑ᵢ ψ_{i,k}(y) N_{i,k}(x)`, and the de Boor–Fix functionals satisfy `λᵢ N_{j,k} = δᵢⱼ`, so they read off B-spline coefficients ([`marsden_identity`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Marsden.html#TauCeti.marsden_identity), [`deBoorFix_bSpline`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/DeBoorFix.html#TauCeti.deBoorFix_bSpline)).
- **The B-spline as a divided difference** — for nondecreasing knots, `N_{i,k}(x) = (t_{i+k+1} − tᵢ) [tᵢ, …, t_{i+k+1}] (· − x)₊^k` at every `x`, knots included. Its Peano-kernel counterpart writes divided differences as integrals against B-splines ([`bSpline_eq_dividedDifference`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/DividedDifference.html#TauCeti.bSpline_eq_dividedDifference), [`dividedDifference_eq_integral_bSpline`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/PeanoKernel.html#Monotone.dividedDifference_eq_integral_bSpline)).
- **Dimension of a spline space** — splines of degree `n` with multiplicities `mᵢ ≤ n + 1` at the interior breakpoints form a space of dimension `n + 1 + ∑ mᵢ` ([`finrank_splineSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Space.html#TauCeti.finrank_splineSpace)).

### Notable definitions and infrastructure

- **The divided difference with repeated nodes** ([`dividedDifference`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/DividedDifference/Basic.html#TauCeti.dividedDifference)) is defined by the recurrence and is total, taking the value `f⁽ⁿ⁾(x₀)/n!` when the outer nodes agree. This is what lets the B-spline identities hold at the knots.
- **The de Boor–Fix functional** ([`deBoorFix`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/DeBoorFix.html#TauCeti.deBoorFix)) is local and linear on functions that are `C^k` at the evaluation point. Applied to a B-spline combination it [returns a single coefficient](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/DeBoorFix.html#TauCeti.deBoorFix_sum_mul_bSpline). That is the linear-independence half of Curry–Schoenberg.
- **The spline space** ([`splineSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/Space.html#TauCeti.splineSpace)) consists of tuples of polynomial pieces whose jumps are divisible by `(X − x_{i+1})^{n+1−mᵢ}`. A linear equivalence with the first piece and the jump quotients gives its dimension.

### Roadmap coverage

- **Layer 2** is done:
  - the recurrence, the polynomial pieces, support and positivity;
  - [smoothness `C^{k−μ}`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/Smoothness.html#TauCeti.contDiffAt_bSpline) at a knot of multiplicity `μ ≤ k`;
  - the divided-difference form, the derivative and the Peano kernel;
  - the partition of unity, Marsden's identity and the dual functionals.

  Boehm's knot insertion is also proved.
- **Layer 1** is partial. §§1.1–1.2 are done, and so are the polynomial case and Leibniz's rule from §1.3. A search of the tree finds no mean value theorem and no continuity in the nodes.
- **Layer 3** is partial. §3.1 is done. Nothing for the extended partition, Curry–Schoenberg or Schoenberg–Whitney is in the tree.
- **Layer 4** is partial. §§4.1–4.2 are done. §4.3, the error bounds with the Hall–Meyer constants, is untouched.
- **Layers 5–7** are untouched. The tree has nothing on multiresolution analyses, wavelets or n-term approximation.

## The frontier

- **Curry–Schoenberg (§3.2)** — this needs the extended partition and a proof that the B-spline pieces lie in the spline space and span it. Linear independence can come from the de Boor–Fix coefficient extraction, and spanning then follows from the dimension count.
- **Error of complete spline interpolation (§4.3)** — the error bound with constant two, the Hall–Meyer constants and their sharpness. The complete interpolant they are stated for now exists and is unique.
- **Mean value theorem and continuity in the nodes (§1.3)** — both are still open. The roadmap proves the mean value theorem via Rolle's theorem with multiplicities from RungePhenomenonAndLebesgueConstants, and continuity via Hermite–Genocchi. The Peano kernel landed without either, since its Peano representation allows repeated nodes as long as the outer two differ.
- **Schoenberg–Whitney (§3.3)** — the invertibility criterion for B-spline collocation, which follows Curry–Schoenberg.
- **Layer 7 setting** — this layer does not depend on Layers 1–6. It can start from unconditional bases with Temlyakov's property and the discrete Hardy inequalities of ApproximationSpaces.
