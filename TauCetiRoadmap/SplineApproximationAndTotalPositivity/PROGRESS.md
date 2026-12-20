# Progress log: SplineApproximationAndTotalPositivity

An append-only record of what landed on the SplineApproximationAndTotalPositivity roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"98248a09593ede205f5b8c35d3ab49ae4816c1dd","prs":[59806],"roadmap":"SplineApproximationAndTotalPositivity","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
## SplineApproximationAndTotalPositivity: 2026-12-15 to 2026-12-15 (`98248a0` to `46823f4`)

The roadmap's first result is Boehm's knot insertion formula, [`bSpline_eq_boehm`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.bSpline_eq_boehm) (TauCeti#59806). When a knot `u ∈ [t l, t (l + 1))` is inserted into a nondecreasing knot sequence, every B-spline of degree `k` becomes a combination of two consecutive B-splines of the refined sequence, with weights [`boehmWeight`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.boehmWeight) that [lie in `[0, 1]`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.boehmWeight_mem_Icc). Summed against a coefficient vector, this gives the [refined-coefficient formula](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.sum_mul_bSpline_eq_sum_insertKnot), in which each new coefficient is a convex combination of two neighbouring old ones. The refined sequence [`insertKnot`](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.insertKnot) comes with lemmas on where each knot moves and a proof that it [stays nondecreasing](https://taucetiproject.org/docs/TauCeti/Analysis/Spline/BSpline/KnotInsertion.html#TauCeti.monotone_insertKnot). This finishes §1.1 of Layer 1.

What is still missing is the other half of Layer 1: the lemma that these convex combinations do not increase the number of sign changes of the coefficients. Total positivity and variation diminution in Layers 2 and 3 are both built on that lemma. Nothing from Layers 2–6 has landed yet.
