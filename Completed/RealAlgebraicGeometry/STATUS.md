<!--tauceti-status:v1 {"roadmap":"RealAlgebraicGeometry","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"}],"readme_sha":"90042ab5929cc7307e694c618e30bb9ee0d4d4e79b5e3c9c7bb1cc88f9567e24","roadmap":"RealAlgebraicGeometry","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: RealAlgebraicGeometry

This file documents the status of the RealAlgebraicGeometry roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All eight layers are done. Over `ℝ` the roadmap has the full Collins route to CAD and unconditional quantifier elimination. It has McCallum's order-invariant projection under well-orientedness. It also has Lazard's valuation-invariant projection, which needs no such hypothesis and runs on squarefree bases. Recent work refines what is already in place, most recently the multivariate Cauchy-integral tools under the analytic layer.

### Named results

- **Validity of Lazard's projection** — every finite family of real polynomials in `n` variables has a CAD of `ℝⁿ` into analytic submanifolds, and on each cell every member has constant Lazard valuation and constant sign. There is no well-orientedness hypothesis, and members may be nullified. The valuation is read with the coordinates in reverse order: [`exists_isCAD_lazardValuationReindex_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/CAD/Lazard/Existence.html#TauCeti.exists_isCAD_lazardValuationReindex_eq).
- **Correctness of McCallum's projection** — a well-oriented family has a CAD into analytic submanifolds on which every member has constant order of vanishing: [`exists_isCAD_orderAt_eq_of_isMcCallumWellOriented`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/CAD/McCallum/Basic.html#TauCeti.exists_isCAD_orderAt_eq_of_isMcCallumWellOriented).
- **Existence of adapted CADs** — every finite family of real polynomials has a sign-invariant cylindrical algebraic decomposition, proved through [Collins delineability](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Projection/Delineability.html#TauCeti.nonempty_delineation_of_signInvariant_collinsProjection): [`exists_isCAD_signInvariant`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/CAD/Existence.html#TauCeti.exists_isCAD_signInvariant).
- **The Tarski–Seidenberg theorem** — projections of semialgebraic subsets of real space are semialgebraic. This is an [instance over `ℝ`](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/CAD/Existence.html#TauCeti.instHasSemialgebraicProjectionsReal), so [quantifier elimination](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Semialgebraic/QuantifierElimination.html#TauCeti.exists_isQF_realize_iff) holds there unconditionally.
- **Thom's lemma** — if a sign is prescribed for a polynomial and for each of its derivatives, the points realising those signs form an open interval or a set with at most one point: [`preimage_derivativeSign_subsingleton_or_eq_Ioo`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Thom/Interval.html#Polynomial.preimage_derivativeSign_subsingleton_or_eq_Ioo).

### Notable definitions and infrastructure

- **The local discriminant theorem.** Take a polynomial of constant degree over a connected analytic submanifold. If it is nowhere nullified there and its discriminant has constant order, it is [analytically delineable](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Discriminant/Global.html#TauCeti.exists_analytic_delineation_of_orderAt_discr_eq). This drives the McCallum results. It rests on a parametrised Puiseux theory and on multivariate Cauchy integrals over a torus. In that theory a Cauchy coefficient of an analytic function [is read off from the term of matching degree](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/PowerSeries/Identification.html#HasFPowerSeriesOnBall.torusIntegral_cauchyCoeff) in its power series.
- **Squarefree bases.** [`IsSquarefreeBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/SquarefreeBasis.html#Finset.IsSquarefreeBasis) gives primitive, squarefree, pairwise coprime factors that reconstruct each input up to a constant. Both McCallum's and Lazard's projection and lifting are stated for such a basis, so neither needs a factorisation into irreducibles.
- **Lazard lifting.** A family has a Lazard delineation over a connected analytic submanifold on which its Lazard projection is [valuation-invariant](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Projection/Lazard/Lifting.html#TauCeti.nonempty_lazardDelineation_of_lazardProjection). This is the inductive step of the Lazard recursion.

### Roadmap coverage

Layers 1–8 are all done. Layer 1 has ordered real closures, real closed fields characterised by algebraically closed quadratic extensions, Sturm–Tarski with the Cauchy index on every kind of interval, and Thom encodings. Layer 2 has subresultants, the gcd and root-count criteria, and the structure theorem along signed remainders. Layer 3 has BKR sign determination and semialgebraic descriptions, including the ordered root loci of a finite family. Layer 4 has root continuity, with multiset matching and common matching for finite families. Layers 5–8 cover Collins delineability, CAD and quantifier elimination over `ℝ`, McCallum's projection with its analytic toolkit, and Lazard evaluation, projection and CAD existence. The required example of a [nullified polynomial with a Lazard delineation](https://taucetiproject.org/docs/TauCeti/Geometry/RealAlgebraic/Stack/Lazard/Nullified.html#TauCeti.lazardDelineationNullifiedExample) is there. The README defines the Lazard projection for an irreducible basis. The tree goes further and lifts from a squarefree basis, while keeping the irreducible-basis statements.

## The frontier

- **No README milestone remains open.** Every layer's targets are proved. The README chose to state the topological and CAD results over `ℝ`, not over an arbitrary real closed field, so that generalisation is not a target.
- **Lazard's theorem in the native coordinate order** is optional. The validity theorem reads the Lazard valuation with the coordinates reversed, which matches how the recursion adds them. At top level the tree has only this reindexed statement. Lazard valuation is not invariant under permuting coordinates, so the order is part of the statement.
