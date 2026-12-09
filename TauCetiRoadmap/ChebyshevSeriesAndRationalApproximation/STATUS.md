<!--tauceti-status:v1 {"roadmap":"ChebyshevSeriesAndRationalApproximation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Mairhuber–Curtis (§1.3), alternation and de la Vallée Poussin in a Haar space (§1.4), Haar's theorem (§1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Bernstein's lemma (§5.1), geometric convergence on ellipses (§5.2), Bernstein's converse (§5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"241fb16a193effe83d7ecf65abf3752ac670a4ec5aaa045b6b23c2b8c7181722","roadmap":"ChebyshevSeriesAndRationalApproximation","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: ChebyshevSeriesAndRationalApproximation

This file documents the status of the ChebyshevSeriesAndRationalApproximation roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has two footholds. In Layer 1, the definition of a Haar space and its two classical characterizations are proved, with polynomials as the first examples. In Layer 5, the Bernstein ellipse is defined and its membership tests are proved. No summit theorem has landed. Chebyshev series, the projection and Faber's theorem, the Jackson–Favard estimates, rational approximation, the Padé table, de Montessus de Ballore and Stieltjes series have not begun.

### Named results

- **The zero-count characterization of Haar spaces** — a subspace of `C(K, ℝ)` of dimension at least N is a Haar space of dimension N exactly when no nonzero element vanishes at N distinct points ([`isHaarSpace_iff_forall_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace.html#TauCeti.isHaarSpace_iff_forall_eq_zero)).
- **The collocation-determinant characterization** — for any basis b₁, …, b_N, the space is Haar exactly when det(b_j(x_i)) ≠ 0 at every N distinct points ([`isHaarSpace_iff_det_ne_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace.html#TauCeti.isHaarSpace_iff_det_ne_zero)).
- **Polynomials form Haar spaces** — on a set of reals with at least N points, or an infinite one, the restrictions of the polynomials of degree less than N form a Haar space of dimension N ([`isHaarSpace_polyRestrict`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace.html#TauCeti.isHaarSpace_polyRestrict)).
- **Joukowski points of the Bernstein ellipse** — for ρ ≥ 1 and |w| ≥ 1, (w + w⁻¹)/2 lies in E_ρ exactly when |w| < ρ. This is the identification that Bernstein's lemma will use ([`joukowski_mem_bernsteinEllipse_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Approximation/BernsteinEllipse.html#TauCeti.joukowski_mem_bernsteinEllipse_iff)).

### Notable definitions and infrastructure

- **Haar spaces** ([`IsHaarSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace.html#TauCeti.IsHaarSpace)) are defined by unique interpolation at N distinct points. A space with this property has [dimension N](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace.html#TauCeti.IsHaarSpace.finrank_eq) once K has N distinct points. Mairhuber–Curtis, alternation and Haar's theorem can all be stated against this interface.
- **The collocation map** ([`collocationMap`](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace.html#TauCeti.collocationMap)) evaluates a subspace at chosen points as a linear map, so the Haar condition reduces to [bijectivity](https://taucetiproject.org/docs/TauCeti/Analysis/Approximation/HaarSpace.html#TauCeti.isHaarSpace_iff_bijective) and the arguments become finite-dimensional linear algebra.
- **The Bernstein ellipse** ([`bernsteinEllipse`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Approximation/BernsteinEllipse.html#TauCeti.bernsteinEllipse)) is defined by focal distances. It is open, nested in ρ and contains [−1, 1] for ρ > 1. The roadmap's real and imaginary parameter tests are proved, in the slightly broader range ρ ≥ 1.

### Roadmap coverage

Layer 1 is partial: §1.1 and §1.2 are done, while §1.3 (Mairhuber–Curtis), §1.4 (equioscillation and de la Vallée Poussin in a Haar space) and §1.5 (Haar's theorem) are untouched. Layer 5 is partial: of §5.1, the ellipse and its parameter characterizations are done but Bernstein's lemma is not, and §5.2 (geometric convergence) and §5.3 (Bernstein's converse) are untouched. Layers 2, 3, 4, 6, 7, 8, 9 and 10 are untouched. This is the first report for the roadmap, so these verdicts rest only on the work recorded here.

## The frontier

- **Bernstein's lemma (§5.1)** — a polynomial of degree d bounded by M on [−1, 1] is bounded by ρ^d M on E_ρ. The Joukowski characterization is in place, and what remains is the maximum-principle argument on the unit disk.
- **Alternation in a Haar space (§1.4)** — define equioscillation, then prove de la Vallée Poussin's bound and the alternation theorem for Haar spaces on an interval. The zero count supplies the uniqueness step. This unlocks Haar's theorem and best rational approximation (Layer 7).
- **Haar's theorem and Mairhuber–Curtis (§§1.3, 1.5)** — unique best approximation characterizes Haar spaces on compact Hausdorff K, and no Haar space of dimension at least 2 exists on a set in ℝ^d (d ≥ 2) with an interior point. The determinant characterization is the input for Mairhuber–Curtis, which also needs path-connectedness of a punctured ball.
- **Chebyshev coefficients (§3.1)** — `chebyshevCoeff`, the projection and the Chebyshev interpolant, the second foundation, have not appeared. Layers 3 and 4 and the geometric rates of §5.2 all wait on them.
- **The Padé table (Layer 8)** — purely algebraic and independent of every other layer, so it can be started in parallel with Layers 1, 3 and 5.
